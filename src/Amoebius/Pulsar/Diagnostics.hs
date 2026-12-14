{-# LANGUAGE OverloadedStrings #-}

-- | Pure observations of the native client's protocol encoder and decoder.
module Amoebius.Pulsar.Diagnostics (connectWireObservation, idObservation) where

import Amoebius.Pulsar.Frame (FrameError, FrameSummary (..), connectFrameGolden, decodeFrameSummary)
import Amoebius.Pulsar.Internal.Protocol (freshEntityId, freshRequestId)
import Amoebius.Pulsar.Internal.Types (NativeClient (..))
import Control.Concurrent.MVar (newMVar)
import Control.Exception (bracket)
import Control.Monad (replicateM)
import Data.IORef (newIORef)
import Network.Socket (Family (AF_UNIX), SocketType (Stream), close, defaultProtocol, socketPair)
import Data.ByteString qualified as ByteString
import Data.Text (Text)
import Data.Text qualified as Text
import Numeric (showHex)

-- | Emit the actual connect frame and its decoded summary, without network I/O.
connectWireObservation :: Either FrameError Text
connectWireObservation = do
  bytes <- connectFrameGolden
  summary <- decodeFrameSummary bytes
  pure $ Text.unlines
    [ "connect\t" <> Text.pack (concatMap hex (ByteString.unpack bytes))
    , Text.intercalate "\t" ["decoded", Text.pack (summaryCommandType summary), Text.pack (show (summaryHasMetadata summary)), Text.pack (show (summaryPayloadBytes summary))]
    ]
 where
  hex byte = case showHex byte "" of [digit] -> ['0', digit]; digits -> digits

-- | Draw three request ids and three entity ids from a client over a local socket pair; no network.
idObservation :: IO Text
idObservation = bracket (socketPair AF_UNIX Stream defaultProtocol) (\(near, far) -> close near >> close far) $ \(near, _) -> do
  client <- NativeClient near <$> newIORef 1 <*> newIORef 1 <*> newIORef [] <*> newMVar ()
  requests <- replicateM 3 (freshRequestId client)
  entities <- replicateM 3 (freshEntityId client)
  pure (Text.intercalate "\t" ["ids", Text.intercalate "," (map (Text.pack . show) requests), Text.intercalate "," (map (Text.pack . show) entities)] <> "\n")
