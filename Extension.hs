module Extension (manifest, stylesheet, selector, treeSelector, svg) where

import Data.Char (isAscii, isAlphaNum, ord)
import Data.List (intercalate)
import Numeric (showHex)
import Icons
import Artwork (file, plainFolder)

manifest :: String
manifest = unlines
  [ "{"
  , "  \"manifest_version\": 3,"
  , "  \"name\": \"ParrotIcons\","
  , "  \"version\": \"0.3.0\","
  , "  \"description\": \"Iconos para archivos y carpetas de repositorios en GitHub.\","
  , "  \"content_scripts\": [{"
  , "    \"matches\": [\"https://github.com/*\"],"
  , "    \"css\": [\"icons.css\"],"
  , "    \"run_at\": \"document_start\""
  , "  }]"
  , "}"
  ]

svg :: String -> String
svg drawing = "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'>" ++ drawing ++ "</svg>"

-- Drawings use printable ASCII. Escape punctuation including # and quotes.
encode :: Char -> String
encode c | isAscii c && isAlphaNum c = [c]
         | otherwise = '%' : showHex (ord c) ""

icon :: Target -> String
icon File = "svg.octicon-file"
icon Directory = "svg.octicon-file-directory-fill"

suffix :: Target -> String -> Bool
suffix File ('.':_) = True
suffix _ _ = False

selector :: Target -> String -> String
selector target name = ".react-directory-filename-column" ++ condition ++ " > " ++ icon target
  where
    condition | null name = ""
              | otherwise = ":has(a[title" ++ op ++ "'" ++ name ++ "' i])"
    op = if suffix target name then "$=" else "="


-- The direct child prevents the parent icon from styling nested rows.
treeSelector :: Target -> String -> String
treeSelector target name = "[role=tree] [role=treeitem]" ++ condition
  ++ " > .PRIVATE_TreeView-item-container " ++ treeIcon
  where
    treeIcon = case target of
      File -> icon File
      Directory -> "svg:is(.octicon-file-directory-fill,.octicon-file-directory-open-fill)"
    condition | null name = ""
              | suffix target name = "[id$='" ++ name ++ "-item' i]"
              | otherwise = ":is([id='" ++ name ++ "-item' i],[id$='/" ++ name ++ "-item' i])"

render :: Rule -> String
render (Rule target names drawing) =
  intercalate ",\n" [s target n | n <- names, s <- [selector,treeSelector]]
  ++ " { background: center / contain no-repeat url(\"data:image/svg+xml,"
  ++ concatMap encode (svg drawing) ++ "\") !important; fill: transparent !important; }\n"

-- Separate mixed groups so exact names always override suffixes.
stylesheet :: String
stylesheet = "@supports selector(:has(a)) {\n@media (forced-colors: none) {\n"
  ++ render (Rule File [""] file)
  ++ render (Rule Directory [""] plainFolder)
  ++ concatMap render ordered
  ++ "@media (hover:hover) and (prefers-reduced-motion:no-preference) {\n"
  ++ ".react-directory-filename-column > svg:is(.octicon-file,.octicon-file-directory-fill) {transition:scale 140ms ease}\n"
  ++ ".react-directory-row:hover .react-directory-filename-column > svg:is(.octicon-file,.octicon-file-directory-fill) {scale:1.125}\n"
  ++ "}\n}\n}\n"
  where
    ordered = [Rule t ns art | isSuffix <- [True,False], Rule t names art <- catalog,
               let ns = filter ((== isSuffix) . suffix t) names, not (null ns)]
