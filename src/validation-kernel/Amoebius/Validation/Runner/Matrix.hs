{-# LANGUAGE OverloadedStrings #-}

-- | The bounded cold-unit matrix (DL-0045). Independent units run side by side,
-- at most the width at once, and their results return in selection order whatever
-- the completion order. The executor drains and never cancels; classifying a
-- result is the caller's work. The width comes only from host capacity under a
-- compiled cap: no argument, environment variable or gate-specification field
-- supplies it, and the reading enters no verdict or digest.
module Amoebius.Validation.Runner.Matrix
  ( Width
  , widthValue
  , serialWidth
  , matrixHardCap
  , HostCapacity (..)
  , matrixWidth
  , admissionAllows
  , parseMemInfoKiB
  , parseDfAvailableKiB
  , probeHostCapacity
  , Admission (..)
  , hostAdmission
  , runUnits
  ) where

import Control.Concurrent.Class.MonadSTM (MonadSTM, atomically, modifyTVar', newTVarIO, readTVar, readTVarIO, retry)
import Control.Exception (IOException, try)
import Control.Monad (forM, when)
import Control.Monad.Class.MonadAsync (MonadAsync, async, waitCatch)
import Control.Monad.Class.MonadThrow (MonadMask, SomeException, finally)
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.IO qualified as TextIO
import GHC.Conc (getNumProcessors, threadDelay)
import System.Exit (ExitCode (..))
import System.Process (readProcessWithExitCode)
import Text.Read (readMaybe)

-- | The number of units the executor runs at once; always at least one.
newtype Width = Width Int deriving (Eq, Ord, Show)

widthValue :: Width -> Int
widthValue (Width value) = value

-- | The fail-safe width used when host capacity is unavailable.
serialWidth :: Width
serialWidth = Width 1

-- | The compiled cap on concurrent units.
matrixHardCap :: Int
matrixHardCap = 8

-- | Host capacity in KiB, read only to bound concurrency.
data HostCapacity = HostCapacity
  { hostProcessors :: Int
  , hostAvailableKiB :: Integer
  , hostDiskFreeKiB :: Maybe Integer
  }
  deriving (Eq, Show)

perUnitMemoryKiB, validatorReserveKiB, perUnitDiskKiB :: Integer
perUnitMemoryKiB = 8 * 1024 * 1024
validatorReserveKiB = 4 * 1024 * 1024
perUnitDiskKiB = 8 * 1024 * 1024

processorReserve :: Int
processorReserve = 2

-- | The width for a host: the cap, the spare processors, the memory budget and
-- the free disk each bound it; an unreadable host runs serially.
matrixWidth :: Maybe HostCapacity -> Width
matrixWidth Nothing = serialWidth
matrixWidth (Just host) = Width (max 1 (minimum [matrixHardCap, hostProcessors host - processorReserve, memoryBound, diskBound]))
 where
  memoryBound = fromInteger (max 0 ((hostAvailableKiB host - validatorReserveKiB) `div` perUnitMemoryKiB))
  diskBound = maybe matrixHardCap (\free -> fromInteger (max 0 (free `div` perUnitDiskKiB))) (hostDiskFreeKiB host)

-- | Whether another unit may start beside the running ones.
admissionAllows :: HostCapacity -> Bool
admissionAllows host = hostAvailableKiB host >= perUnitMemoryKiB + validatorReserveKiB `div` 2 && maybe True (>= perUnitDiskKiB) (hostDiskFreeKiB host)

-- | The value of one @/proc/meminfo@ field in KiB.
parseMemInfoKiB :: Text -> Text -> Maybe Integer
parseMemInfoKiB field contents = case [rest | line <- Text.lines contents, Just rest <- [Text.stripPrefix (field <> ":") line]] of
  [rest] -> case Text.words rest of
    [value, "kB"] -> readMaybe (Text.unpack value)
    _ -> Nothing
  _ -> Nothing

-- | The available KiB in POSIX @df -Pk@ output for one filesystem.
parseDfAvailableKiB :: Text -> Maybe Integer
parseDfAvailableKiB output = case drop 1 (Text.lines output) of
  [row] -> case Text.words row of
    (_ : _ : _ : available : _) -> readMaybe (Text.unpack available)
    _ -> Nothing
  _ -> Nothing

-- | Read processor count, available memory and free disk under the given root.
probeHostCapacity :: FilePath -> IO (Maybe HostCapacity)
probeHostCapacity root = do
  processors <- getNumProcessors
  meminfo <- try (TextIO.readFile "/proc/meminfo") :: IO (Either IOException Text)
  disk <- try (readProcessWithExitCode "df" ["-Pk", root] "") :: IO (Either IOException (ExitCode, String, String))
  let free = case disk of
        Right (ExitSuccess, out, _) -> parseDfAvailableKiB (Text.pack out)
        _ -> Nothing
  pure (either (const Nothing) (fmap (\available -> HostCapacity processors available free) . parseMemInfoKiB "MemAvailable") meminfo)

-- | A gate consulted before each dispatch beyond the first running unit.
data Admission m = Admission
  { admissionCheck :: m Bool
  , admissionPause :: m ()
  }

-- | The host admission: re-read capacity before each further unit and pause
-- fifteen seconds while it refuses.
hostAdmission :: FilePath -> Admission IO
hostAdmission root = Admission (maybe True admissionAllows <$> probeHostCapacity root) (threadDelay 15000000)

-- | Run every unit with at most the width in flight, dispatching in input order.
-- Results return in input order. A unit's synchronous failure is its own
-- 'Left'; no unit is cancelled because another failed.
runUnits :: (MonadAsync m, MonadMask m) => Width -> Admission m -> [a] -> (a -> m b) -> m [Either SomeException b]
runUnits width admission items act = do
  inFlight <- newTVarIO (0 :: Int)
  let acquire = do
        atomically (readTVar inFlight >>= \running -> when (running >= widthValue width) retry)
        running <- readTVarIO inFlight
        allowed <- if running == 0 then pure True else admissionCheck admission
        if allowed then atomically (modifyTVar' inFlight (+ 1)) else admissionPause admission >> acquire
  workers <- forM items $ \item -> do
    acquire
    async (act item `finally` atomically (modifyTVar' inFlight (subtract 1)))
  mapM waitCatch workers
