module Languages where

import Artwork

-- Hand-tuned small marks. Glyphs are outlines, not installed fonts.
haskell, python, react, java, vue, kotlin, ruby, rust, go, git, docker, npm :: String
haskell = path "9063ce" "M0 2H3L7 8L3 14H0L4 8ZM4 2H7L15 14H12L9.5 10.2L7 14H4L8 8Z"
  ++ path "bc8ef0" "M9 2.5H16V4.5H10.3ZM11 6H16V8H12.3Z"
python = snake "3c8ac4" ++ "<g transform='rotate(180 8 8)'>" ++ snake "f9c844" ++ "</g>"
  where snake c = path c "M4 4V2.8Q4 .5 8 .5T12 2.8V5Q12 7.5 9.5 7.5H6.2Q3.3 7.5 3.3 10V11.5H2.6Q.5 11.5 .5 8T2.8 4.8H8V4Z" ++ dot "ffffff" "6.3" "2.5" ".8"
react = dot "16a8d0" "8" "8" "1.5" ++ concat
  ["<ellipse cx='8' cy='8' rx='7.25' ry='2.85' transform='rotate(" ++ show n ++ " 8 8)' stroke='#16a8d0' stroke-width='1.1' fill='none'/>" | n <- [0,60,120::Int]]
java = stroke "1.3" "ef6e33" "M7 6C3 3 9 3 9 1M10 6Q8 5 11.5 3"
  ++ path "3799ce" "M2 7Q7 8.5 12 7Q12 13 7 13T2 7Z" ++ stroke "1.25" "3799ce" "M12 8Q16 8 12 11M2 14Q7 15 13 14"
vue = path "38b886" "M0 2H4L8 9L12 2H16L8 15Z" ++ path "527597" "M4 2H6.5L8 4.6L9.5 2H12L8 9Z"
kotlin = gradient "ec4bc3" "7656e2" ++ path "gradient" "M1 1H15L8 8L15 15H1Z" ++ path "f98752" "M1 1H8L1 8Z"
ruby = path "eb445a" "M1 9L6 2L13 1L15 4L13 15L4 14Z" ++ path "ff9393" "M1 9L6 2L13 1L9 7Z"
  ++ path "bb2240" "M9 7L13 15L4 14Z" ++ path "ff6573" "M9 7L13 1L15 4Z" ++ path "df3446" "M1 9L9 7L4 14Z"
rust = concat ["<g transform='rotate(" ++ show n ++ " 8 8)'>" ++ path "bf5931" "M7 .25H9V15.75H7Z" ++ "</g>" | n <- [0,30..150::Int]]
  ++ dot "c45b34" "8" "8" "6.6" ++ letterR "fff4e7"
letterR :: String -> String
letterR c = stroke "1.8" c "M5.5 11.5V4.5H8.5C12 4.5 12 8.5 8.5 8.5H6M8.5 8.5L11 11.5"
go = stroke "1" "07a7c9" "M.5 6H3M1.5 8H2.5M.5 10H2.5"
  ++ stroke "1.65" "07a7c9" "M9 5.5C5.2 2.7 1.4 11.2 6.6 11.2Q8.8 11.2 9 8.4H7"
  ++ "<ellipse transform='rotate(18 12.6 8)' cx='12.6' cy='8' rx='2.35' ry='3.1' fill='none' stroke='#07a7c9' stroke-width='1.55'/>"
git = path "ec552f" "M7 1Q8 0 9 1L15 7Q16 8 15 9L9 15Q8 16 7 15L1 9Q0 8 1 7Z"
  ++ line "fff6f2" "M5 3.1L11 9M7.3 5.4V11.4"
  ++ concat [dot "fff6f2" x y "1.35" | (x,y) <- [("7.3","5.4"),("11","9"),("7.3","11.4")]]
docker = path "228bdc" "M.5 8.5H11Q13 8.5 12.5 5.5Q14 6 14.5 7H16Q15.5 9 13.5 9Q11.7 14.5 6 14.5Q1 14.5 .5 8.5Z"
  ++ concat [rect "228bdc" x y 2 2 0 | (x,y) <- [(1,6),(4,6),(7,6),(10,6),(4,3),(7,3),(7,0)]]
  ++ dot "ffffff" "3.5" "10.5" ".7"
npm = path "dc4044" "M0 3H16V12H9V14H6V12H0Z"
  ++ path "ffffff" "M1 5H4.5V10H3.25V6.3H2.25V10H1ZM5.5 5H9V10H6.8V11.5H5.5ZM6.8 6.3V8.7H7.8V6.3ZM10 5H15V10H14V6.3H13V10H12V6.3H11V10H10Z"

javascript, typescript, html, css, json, xml, markdown, cmake :: String
javascript = rect "f6d74a" 1 1 14 14 2 ++ stroke "1.45" "282516" "M7 7V11C7 13.5 4.6 13.5 4 12" ++ letterS "282516"
typescript = rect "3279c6" 1 1 14 14 2 ++ stroke "1.45" "ffffff" "M3 7H7.5M5.25 7V12.5" ++ letterS "ffffff"
letterS :: String -> String
letterS c = stroke "1.4" c "M12.5 7.6C11 6 8 7.8 10.1 9.2L12 10.2C14.3 11.6 11 14.3 9.2 12"
webShield :: String -> String -> String -> String
webShield c light mark = path c "M1 1H15L13.5 13.5L8 15.5L2.5 13.5Z" ++ path light "M8 2.5H13.4L12.2 12.5L8 14Z" ++ path "ffffff" mark
html = webShield "dd4925" "f47543" "M4 3.5H12L11.8 5.3H6L6.2 6.7H11.6L11 11.6L8 12.6L5 11.6L4.8 9.3H6.6L6.7 10.3L8 10.8L9.4 10.3L9.6 8.4H4.5Z"
css = webShield "1973bb" "359bd8" "M4 3.5H12L11 11.6L8 12.6L5 11.6L4.8 9.3H6.6L6.7 10.3L8 10.8L9.4 10.3L9.6 8.4H6V6.7H9.8L10 5.3H4.2Z"
json = stroke "1.7" "d9a026" "M6 2Q4 2 4 5.5Q4 8 2 8Q4 8 4 10.5Q4 14 6 14M10 2Q12 2 12 5.5Q12 8 14 8Q12 8 12 10.5Q12 14 10 14"
xml = line "e78c3c" "M4.5 4L1 8L4.5 12M11.5 4L15 8L11.5 12M9.5 2L6.5 14"
markdown = rect "398aca" 0 2 16 12 2 ++ path "ffffff" "M1.5 11V5H3.3L5 7.3L6.7 5H8.5V11H6.8V7.7L5 10L3.2 7.7V11ZM11 5H13V8.5H15L12 11.5L9 8.5H11Z"
cmake = path "49a4e9" "M7.5 1L1 15L7.5 10Z" ++ path "f65b53" "M8.5 1L15 15L8.5 10Z" ++ path "51bf7f" "M3 15L8 11L13 15Z"

cLang, cpp, csharp, php, svelte, lua, dart, elixir, fsharp, swift, rLang :: String
hex :: String -> String -> String
hex a b = path a "M.5 4L8 .3L15.5 4V12L8 15.7L.5 12Z" ++ path b "M.5 12L8 8L15.5 4V12L8 15.7Z"
cLang = hex "599fdc" "2464ae" ++ stroke "2.3" "ffffff" "M11 5Q10 4 8 4A4 4 0 1 0 11 11"
cpp = hex "4c95d6" "225da3" ++ stroke "2" "ffffff" "M8 5A3.5 3.5 0 1 0 8 11"
  ++ stroke "1" "ffffff" "M8.5 8H11.1M9.8 6.7V9.3M12.2 8H14.8M13.5 6.7V9.3"
csharp = hex "ac69dc" "8235ac" ++ stroke "2" "ffffff" "M8 5A3.5 3.5 0 1 0 8 11"
  ++ stroke "1" "ffffff" "M9 7H14M9 9H14M11 5.5L10 10.5M13.4 5.5L12.4 10.5"
php = "<ellipse cx='8' cy='8' rx='8' ry='5' fill='#8e9bd1'/>"
  ++ stroke "1.1" "172347" "M2 11L3 6.7H4.2Q6.5 7 4.2 9.3H2.5M6.3 9.3L7.4 5M7 6.7H9L8.4 9.3M10 11L11 6.7H12.2Q14.5 7 12.2 9.3H10.5"
svelte = stroke "2.5" "f4511c" "M12.8 6Q13.7 3 10.7 2Q9.5 1.6 5 4.5C1 7 5 12 8.7 9M3.2 10Q2.3 13 5.3 14Q6.5 14.4 11 11.5C15 9 11 4 7.3 7"
lua = dot "4666cb" "7.2" "8.8" "6.6" ++ dot "ffffff" "9.5" "6.5" "2.1" ++ dot "6883f8" "14" "2" "1.7"
dart = path "219bd4" "M1 6L6 1H11L15 5V15H6L1 10Z" ++ path "48cff0" "M1 6H9L15 12V15L9 14Z" ++ path "1b699f" "M1 6L10 15H6L1 10Z"
elixir = gradient "c79ce9" "7143a5" ++ path "gradient" "M9 .5C3 5 1 11 5 14C9 17 15 13 13 8Q9 3 9 .5Z"
  ++ path "9763c7" "M9 .5Q3 12 11 14Q4 16 3.5 10Q4 5 9 .5Z" ++ path "e5c9fa" "M8 4Q8 8 12 10Q10 6 8 4Z"
fsharp = path "278bd0" "M.5 8L8 1V5L5 8L8 11V15Z" ++ path "5ec2ee" "M6.5 8L14 1V5L11 8L14 11V15Z"
swift = gradient "ff9452" "ef483b" ++ rect "gradient" 1 1 14 14 3
  ++ path "ffffff" "M2 4L8.8 8.3L5 3L11 7.8Q12 6 10 3Q14 6 12.5 10L14 13Q12 11 10 12Q6 14 2.5 9Q5 11 8 10Z"
rLang = "<ellipse fill='#9eabbc' cx='7.5' cy='7' rx='7.5' ry='5'/>"
  ++ "<ellipse fill='#e6eaf1' cx='8.6' cy='7.4' rx='5.3' ry='3.4'/>" ++ "<g transform='translate(2.5 2.5)'>" ++ letterR "2e78bd" ++ "</g>"
