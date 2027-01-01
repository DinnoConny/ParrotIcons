module Main (main) where

import Control.Monad (unless)
import Data.Char (isAlphaNum, isPrint, isAscii, toLower)
import Data.List (dropWhileEnd, isInfixOf, nub)
import Extension
import Icons
import Artwork (clock, file, plainFolder)

check :: String -> Bool -> IO ()
check name ok = unless ok (fail name)

main :: IO ()
main = do
  let patterns = [(t,map toLower n) | Rule t names _ <- catalog, n <- names]
  check "Duplicate match" (nub patterns == patterns)
  check "Unsafe selector" (all (all (\c -> isAlphaNum c || c `elem` "._-") . snd) patterns)
  let selectors = map splitRule (lines stylesheet)
      splitRule = dropWhileEnd (`elem` " ,") . takeWhile (/= '{')
      drawings = file : plainFolder : [d | Rule _ _ d <- catalog]
  check "Accidentally shared artwork" (length (nub drawings) == length drawings)
  check "History mark" ([d | Rule File ns d <- catalog, "CHANGELOG.md" `elem` ns] == [clock])
  check "No fonts or external artwork" (all (\d -> all (\tag -> not (tag `isInfixOf` d)) ["<text","<image","href=","<script","font-"]) drawings)
  check "Pixel grid" ("viewBox='0 0 16 16'" `isInfixOf` svg clock)
  check "Every pattern reaches both surfaces" (all (\(t,n) -> selector t n `elem` selectors && treeSelector t n `elem` selectors) [(t,n) | Rule t ns _ <- catalog, n <- ns])
  check "Drawing encoding" (all (\(Rule _ _ d) -> all (\c -> isAscii c && isPrint c) d) catalog)
  check "Haskell suffix" (":has(a[title$='.hs' i]) > svg.octicon-file " `isInfixOf` stylesheet ||
                          ":has(a[title$='.hs' i]) > svg.octicon-file," `isInfixOf` stylesheet)
  check "Hidden directory" ("[title='.github' i]" `isInfixOf` selector Directory ".github")
  check "Special filename" ("[title='README.md' i]" `isInfixOf` selector File "README.md")
  check "Nested exact name" ("[id$='/README.md-item' i]" `isInfixOf` treeSelector File "README.md")
  check "Tree suffix" ("[id$='.hs-item' i]" `isInfixOf` treeSelector File ".hs")
  check "Reduced motion" ("prefers-reduced-motion:no-preference" `isInfixOf` stylesheet)
  check "No scripting" (not (".js\"" `isInfixOf` manifest))
  check "High contrast" ("forced-colors: none" `isInfixOf` stylesheet)
  putStrLn ("OK: " ++ show (length patterns) ++ " patterns")
