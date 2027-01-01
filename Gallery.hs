module Main (main) where

import Extension (stylesheet)
import Icons
import System.IO (IOMode(WriteMode), hPutStr, hSetEncoding, utf8, withFile)

-- Exercise the same selectors and background images as the file list.
tile :: Rule -> String
tile (Rule target names _) = "<article title='" ++ unwords names ++ "'>" ++ sample "dark" ++ sample "light"
  ++ "<span>" ++ name ++ "</span></article>"
  where
    name = case names of
      "CHANGELOG":_ -> "CHANGELOG.md"
      "README":_ -> "README.md"
      n:_ -> n
      [] -> ""
    cls = case target of
      Directory -> "octicon-file-directory-fill"
      File -> "octicon-file"
    icon size = "<svg width='" ++ size ++ "' height='" ++ size ++ "' class='" ++ cls ++ "'></svg>"
    sample theme = "<div class='react-directory-filename-column " ++ theme ++ "'>"
      ++ icon "16" ++ icon "32" ++ "<a title='" ++ name ++ "'></a></div>"

main :: IO ()
main = withFile "docs/catalogo.html" WriteMode $ \h -> do
  hSetEncoding h utf8
  hPutStr h $ concat
    [ "<!doctype html><html lang='es'><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1'>"
    , "<title>ParrotIcons · Catálogo</title><style>", stylesheet
    , "*{box-sizing:border-box}body{font:13px system-ui;background:#14171b;color:#f6f8fa;margin:20px auto;padding:0 20px;max-width:1390px}"
    , "h1{font-size:24px;letter-spacing:-1px;margin:0}small{color:#a6b1be;font:13px system-ui;margin-left:16px;letter-spacing:0}"
    , "h2{color:#8fe6ca;font-size:14px;margin:14px 0 8px}section{display:grid;grid-template-columns:repeat(auto-fit,minmax(258px,1fr));gap:6px}"
    , "article,div{display:flex;align-items:center}article{background:#22272e;border-radius:7px;overflow:hidden}"
    , "div{height:48px;padding:8px 10px;gap:8px}a{display:none}.dark{background:#0d1117}.light{background:white}span{padding-left:9px}"
    , "</style><h1>ParrotIcons<small>16 y 32 px · Pasa el cursor para ver los nombres compatibles</small></h1>"
    , section Directory "Carpetas", section File "Archivos", "</html>"
    ]
  where
    section t title = "<h2>" ++ title ++ "</h2><section>" ++ concatMap tile
      ([r | r@(Rule k _ _) <- catalog, k == t] ++ [Rule t ["Por defecto"] ""]) ++ "</section>"
