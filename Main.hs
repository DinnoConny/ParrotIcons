module Main (main) where

import System.Directory (createDirectoryIfMissing)
import Extension (manifest, stylesheet)

main :: IO ()
main = do
  createDirectoryIfMissing True "extension"
  writeFile "extension/manifest.json" manifest
  writeFile "extension/icons.css" stylesheet
