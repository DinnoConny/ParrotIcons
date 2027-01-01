module Icons (Target(..), Rule(..), catalog) where

import Artwork
import Languages

data Target = File | Directory deriving (Eq, Show)
data Rule = Rule Target [String] String deriving Show

catalog :: [Rule]
catalog =
  [ dir "src source sources lib libs core app apps packages include modules internal" "70ebcd" "14b699" "M6 7.5L3.8 9.7L6 12M10 7.5L12.2 9.7L10 12"
  , dir "tests test spec specs __tests__ e2e fixtures mocks testdata" "bfea81" "68ba45" "M4.8 9.6L7 11.8L11.4 7.6"
  , dir "docs doc wiki documentation guides examples samples tutorials" "9ce0ff" "4a9aed" "M4 7.5L8 8.4L12 7.5V11.5L8 12.4L4 11.5ZM8 8.5V12"
  , dir ".gitlab .circleci .husky workflows .git ci actions" "d6baff" "a27be7" "M5 7V12.5M5 10.5Q11 10.5 11 7M4.5 7H5.5M10.5 7H11.5M4.5 12.5H5.5"
  , special ".github" "d6baff" "a27be7" $ path ink "M4 6L6.5 7Q8 6.5 9.5 7L12 6V8C13.5 10 12 12 9.5 12V13.5H6.5V12Q2 11.5 4 8Z"
  , dir "assets images img icons media pictures screenshots fonts resources graphics" "ffbcd6" "ec6397" "M3.8 12L7 8L9 10.5L10.5 9L12.5 12Z"
  , dir "build dist out target bin release releases obj vendor generated" "ffbb87" "f3764d" "M4.5 8.5L8 7L11.5 8.5V11L8 12.5L4.5 11ZM4.5 8.5L8 10L11.5 8.5M8 10V12"
  , dir "config configs settings tools .vscode .idea .devcontainer .config utils" "a6e0ed" "52a7be" "M4.5 8H11.5M4.5 11.5H11.5M6.5 7.3V8.7M9.5 10.8V12.2"
  , dir "scripts commands cli shell hooks tasks" "89e8bf" "31aa7c" "M4.5 7.6L6.7 9.8L4.5 12M8.5 12H11.5"
  , dir "database databases db data migrations sql models schema storage" "8ecbff" "5985e9" "M5 8.2Q8 6.4 11 8.2V11.5Q8 13.2 5 11.5ZM5 9Q8 10.8 11 9"
  , dir "public www web wwwroot static frontend site pages locales i18n" "8ae9fc" "14aecb" "M5 10A3 3 0 1 0 11 10A3 3 0 1 0 5 10M5 10H11M8 7V13"
  , special "components widgets views ui layouts templates styles css themes design" "e2adff" "b56ce1" $ path ink "M4 7H7V9H4ZM9 7H12V9H9ZM4 10.5H7V13H4ZM9 10.5H12V13H9Z"
  , special "server backend api routes controllers services middleware handlers" "ffad91" "ee736b" $ path ink "M3.5 7H12.5V9.3H3.5ZM5 7.5V8.7H6.2V7.5ZM3.5 10.6H12.5V13H3.5ZM5 11.2V12.4H6.2V11.2Z"
  , dir "node_modules dependencies npm .yarn" "aee88a" "69b343" "M4.5 8L8 6.4L11.5 8V11.4L8 13.1L4.5 11.4Z"
  , dir "security auth keys secrets certificates" "ffdb77" "ee9d37" "M5.5 9.5H10.5V12.5H5.5ZM6.5 9V8.5Q8 5.5 9.5 8.5V9"
  , f ".hs .lhs .hsc .hsig .chs .hs-boot" haskell
  , f ".cabal cabal.project cabal.project.local stack.yaml package.yaml hie.yaml" cube
  , f ".py .pyi .pyw .pyx .ipynb requirements.txt Pipfile pyproject.toml" python
  , f ".jsx .tsx" react
  , f ".java .class .jar .gradle" java
  , f ".vue" vue
  , f ".kt .kts" kotlin
  , f ".rb .gemspec Gemfile Rakefile" ruby
  , f ".rs Cargo.toml" rust
  , f ".go go.mod go.sum go.work" go
  , f ".js .mjs .cjs" javascript
  , f ".ts .mts .cts" typescript
  , f ".html .htm" html
  , f ".css .scss .sass .less .styl" css
  , f ".json .jsonc .json5 .geojson .jsonl" json
  , f ".xml .xsl .xsd .xaml .plist .csproj .fsproj .sln" xml
  , f ".yaml .yml" settings
  , f ".toml .ini .cfg .conf .env .env.local .env.production .properties .editorconfig .npmrc .prettierrc .eslintrc .babelrc .clang-format tsconfig.json jsconfig.json" gear
  , f ".sh .ps1 .bat .cmd .bash .zsh .fish .psm1 .bashrc .zshrc" terminal
  , f ".sql .db .sqlite .sqlite3 .mdb .prisma .pgsql" database
  , f ".gitignore .gitattributes .gitmodules .gitkeep .gitconfig .git-blame-ignore-revs" git
  , f "Dockerfile .dockerignore compose.yaml compose.yml docker-compose.yml docker-compose.yaml Containerfile .docker" docker
  , f ".lock package-lock.json pnpm-lock.yaml .pem .crt .key .pfx .asc .gpg .sig" lock
  , f "package.json .npmignore" npm
  , f "Makefile GNUmakefile .mk BUILD WORKSPACE" make
  , f ".md .mdx .markdown .mdown" markdown
  , f "README README.md README.rst README.txt README.mdx CONTRIBUTING.md AUTHORS AUTHORS.md" book
  , f "CHANGELOG CHANGELOG.md CHANGES.md HISTORY.md NEWS.md RELEASES.md" clock
  , f "SECURITY.md CODEOWNERS" shield
  , f "LICENSE LICENSE.md LICENSE.txt COPYING COPYRIGHT NOTICE LICENCE UNLICENSE" license
  , f ".png .jpg .jpeg .webp .avif .gif .ico .bmp .tiff .heic .psd .xcf" picture
  , f ".svg .svgz .ai .eps" vector
  , f ".zip .gz .tar .xz .7z .rar .bz2 .zst .tgz .lz4" archive
  , f ".mp4 .mov .webm .mkv .avi .m4v" video
  , f ".mp3 .wav .ogg .flac .aac .m4a .opus .mid" sound
  , f ".pdf" pdf
  , f ".txt .rst .log .rtf .adoc" paper
  , f ".csv .tsv .xlsx .xls .ods" sheet
  , f ".woff .woff2 .ttf .otf .eot" typeface
  , f ".c .h" cLang
  , f ".cpp .cc .cxx .hpp .hh .hxx" cpp
  , f ".cs .csx" csharp
  , f ".php .phtml" php
  , f ".svelte" svelte
  , f ".lua" lua
  , f ".dart" dart
  , f ".ex .exs" elixir
  , f ".fs .fsi .fsx" fsharp
  , f ".swift" swift
  , f ".r .rmd" rLang
  , f "CMakeLists.txt .cmake" cmake
  ]
  where
    f names = Rule File (words names)
    ink = "163144"
    special names a b mark = Rule Directory (words names) (folder a b mark)
    dir names a b mark = special names a b (stroke "1.25" ink mark)
