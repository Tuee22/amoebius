-- | Warm diagnostic trees (DL-0046, DL-0049). A warm tree keeps its build
-- products so a rerun rebuilds only what changed; its tracked entries are synced
-- to the captured source and its per-run state is cleared before each unit. A warm
-- tree lives beneath the diagnostic root and is never a candidate input.
module Amoebius.Validation.Runner.WarmTree
  ( SyncAction (..)
  , planSync
  , runStateRoots
  , applySync
  , clearRunState
  ) where

import Control.Monad (forM_)
import Data.ByteString qualified as ByteString
import Data.Map.Strict qualified as Map
import System.Directory (createDirectoryIfMissing, executable, getPermissions, removeFile, removePathForcibly, setPermissions)
import System.FilePath (takeDirectory, (</>))

data SyncAction = WriteEntry FilePath Bool ByteString.ByteString | RemoveEntry FilePath
  deriving (Eq, Show)

-- | The actions that make the tree's entries outside @.build@ equal the captured
-- ones: write what is new or changed in bytes or mode, remove what is absent.
planSync :: [(FilePath, Bool, ByteString.ByteString)] -> [(FilePath, Bool, ByteString.ByteString)] -> [SyncAction]
planSync captured current =
  [WriteEntry path mode bytes | (path, mode, bytes) <- captured, Map.lookup path present /= Just (mode, bytes)]
    <> [RemoveEntry path | (path, _, _) <- current, Map.notMember path wanted]
 where
  present = Map.fromList [(path, (mode, bytes)) | (path, mode, bytes) <- current]
  wanted = Map.fromList [(path, ()) | (path, _, _) <- captured]

-- | Per-run state a unit creates and a rerun must not find: observation and
-- completion roots, wire-preparation outputs, the candidate root, the observer
-- temporary root and the compiler journal. Build products stay.
runStateRoots :: [FilePath]
runStateRoots =
  [ ".build/observations"
  , ".build/wire-preparation-observation"
  , ".build/proto/current"
  , ".build/candidate"
  , ".build/observer-tmp"
  , ".build/source-admission/journal"
  ]

applySync :: FilePath -> [SyncAction] -> IO ()
applySync root actions = forM_ actions $ \action -> case action of
  WriteEntry path mode bytes -> do
    createDirectoryIfMissing True (takeDirectory (root </> path))
    ByteString.writeFile (root </> path) bytes
    permissions <- getPermissions (root </> path)
    setPermissions (root </> path) permissions {executable = mode}
  RemoveEntry path -> removeFile (root </> path)

clearRunState :: FilePath -> IO ()
clearRunState root = mapM_ (removePathForcibly . (root </>)) runStateRoots
