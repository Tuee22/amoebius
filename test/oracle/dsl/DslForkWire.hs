{-# LANGUAGE OverloadedStrings #-}

-- | Pulsar command and length-frame expectations, stated independently of
-- both the maintained fork and its generated protobuf bindings.
module DslForkWire (forkWireRows) where

import Data.Char (isDigit, ord)
import Data.List (sort)
import Data.Text qualified as Text
import DslParse (Row, check, readText)
import Numeric (showHex)

forkWireRows :: FilePath -> IO [Row]
forkWireRows path = do
  input <- readText path
  let rows = maybe [] (map (Text.splitOn "\t") . Text.lines) input
      expected =
        [ ("ping", "00000009000000050812920100")
        , ("flow", "0000000c00000008080b5a040807100b")
        , ("send", "0000000c00000008080632040807100b")
        ]
      names = [name | [name, _] <- rows]
      connectFrames = [actual | [key, actual] <- rows, key == "connect"]
  pure (check "wire-fork.discovery" (sort names == sort ("connect" : map fst expected) && length rows == length expected + 1) "command inventory"
    : check "wire-fork.connect" (connectStructure connectFrames) "connect frame differs from the wire contract"
    : [check ("wire-fork." <> name) ([actual | [key, actual] <- rows, key == name] == [value]) "frame differs from the wire contract" | (name, value) <- expected])

-- | The connect frame: consistent length prefixes, the CONNECT type, the client name followed by a
-- numeric version, and protocol version 15 as the last field. The version digits come from the fork identity.
connectStructure :: [Text.Text] -> Bool
connectStructure [frame] =
  let hex = Text.unpack frame
      total = length hex `div` 2
      byteAt offset = fst (head (readHexPair (take 2 (drop (2 * offset) hex))))
      word32 offset = foldl (\acc index -> acc * 256 + byteAt (offset + index)) 0 [0 .. 3 :: Int]
      name = concatMap (\character -> let digits = showHex (ord character) "" in if length digits == 1 then '0' : digits else digits) ("Pulsar-Client-Haskell-v" :: String)
      (before, rest) = Text.breakOn (Text.pack name) frame
  in all (`elem` ("0123456789abcdef" :: String)) hex
      && word32 0 == total - 4 && word32 4 == total - 8
      && Text.pack "0802" `Text.isPrefixOf` Text.drop 16 frame
      && not (Text.null rest) && Text.length before == 28
      && Text.pack "200f" `Text.isSuffixOf` frame
      && (case Text.unpack (Text.take 2 (Text.drop (length name) rest)) of [high, low] -> high == '3' && isDigit low; _ -> False)
connectStructure _ = False

readHexPair :: String -> [(Int, String)]
readHexPair pair = [(value, "") | [high, low] <- [pair], Just a <- [digit high], Just b <- [digit low], let value = a * 16 + b]
 where digit character = lookup character (zip "0123456789abcdef" [0 ..])
