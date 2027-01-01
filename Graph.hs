module Main (main) where

import Data.Char (isAlphaNum, isSpace)
import Data.List (intercalate, isSuffixOf, sort)
import System.Directory (createDirectoryIfMissing, listDirectory)

-- Local Graphify adapter for flat Haskell modules with explicit signatures.
type Fields = [(String,String)]

object :: Fields -> String
object pairs = "{" ++ intercalate "," [show k ++ ":" ++ show v | (k,v) <- pairs] ++ "}"

extract :: [FilePath] -> FilePath -> IO ([String],[String])
extract files file = do
  source <- readFile file
  let numbered = zip [1 :: Int ..] (lines source)
      symbols = [(i,name) | (i,line) <- numbered, not (null line), not (isSpace (head line)), let (names,rest) = break (== "::") (words line), not (null rest), token <- names, let name = filter isAlphaNum token, not (null name)]
      imports = [(i,m ++ ".hs") | (i,line) <- numbered, "import":m:_ <- [words line], m ++ ".hs" `elem` files]
      loc i = [("source_file",file),("source_location","L" ++ show i)]
      node i name = object ([("id",name),("label",name),("file_type","code")] ++ loc i)
      edge i rel name = object ([("source",file),("target",name),("relation",rel),("confidence","EXTRACTED")] ++ loc i)
      qualifiedName n = file ++ "." ++ n
  pure (node (1::Int) file : [node i (qualifiedName n) | (i,n) <- symbols],
        [edge i "defines" (qualifiedName n) | (i,n) <- symbols] ++ [edge i "imports" n | (i,n) <- imports])

main :: IO ()
main = do
  files <- sort . filter (".hs" `isSuffixOf` ) <$> listDirectory "."
  parts <- mapM (extract files) files
  createDirectoryIfMissing True "graphify-out"
  writeFile "graphify-out/graph.json" $
    "{\"directed\":true,\"multigraph\":false,\"graph\":{},\"nodes\":[" ++ intercalate "," (concatMap fst parts)
    ++ "],\"links\":[" ++ intercalate "," (concatMap snd parts) ++ "]}"
