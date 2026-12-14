-- | Observe the native client's actual frame producer and consumer.
module NativeWire (main) where

import Amoebius.Pulsar.Diagnostics (connectWireObservation, idObservation)
import Data.Text.IO qualified as Text
import System.Exit (die)

main :: IO ()
main = idObservation >>= \ids -> either (die . show) (Text.putStr . (<> ids)) connectWireObservation
