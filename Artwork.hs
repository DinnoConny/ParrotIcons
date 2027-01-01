module Artwork (path, stroke, line, dot, ring, rect, gradient, folder, plainFolder, file,
                clock, book, cube, gear, database, terminal, lock, picture, paper, license,
                archive, vector, sound, video, sheet, pdf, typeface, settings, shield, make) where

-- The drawing grid matches GitHub's 16 CSS pixels. Use whole edges for fills
-- and half-pixel centres for thin strokes. No font or platform metrics.
path :: String -> String -> String
path c d = "<path fill='" ++ paint c ++ "' d='" ++ d ++ "'/>"

paint :: String -> String
paint "gradient" = "url(#g)"
paint c = '#' : c

stroke :: String -> String -> String -> String
stroke width c d = "<path fill='none' stroke='#" ++ c ++ "' stroke-width='" ++ width
  ++ "' stroke-linecap='round' stroke-linejoin='round' d='" ++ d ++ "'/>"

line :: String -> String -> String
line = stroke "1.5"

dot :: String -> String -> String -> String -> String
dot c x y r = "<circle fill='" ++ paint c ++ "' cx='" ++ x ++ "' cy='" ++ y ++ "' r='" ++ r ++ "'/>"

ring :: String -> String -> String -> String
ring c r w = "<circle fill='none' cx='8' cy='8' r='" ++ r ++ "' stroke='#" ++ c ++ "' stroke-width='" ++ w ++ "'/>"

rect :: String -> Int -> Int -> Int -> Int -> Int -> String
rect c x y w h r = "<rect fill='" ++ paint c ++ "' x='" ++ show x ++ "' y='" ++ show y
  ++ "' width='" ++ show w ++ "' height='" ++ show h ++ "' rx='" ++ show r ++ "'/>"

gradient :: String -> String -> String
gradient a b = "<defs><linearGradient id='g' x2='0' y2='1'><stop stop-color='#" ++ a
  ++ "'/><stop offset='1' stop-color='#" ++ b ++ "'/></linearGradient></defs>"

-- The mark is deliberately centred on the front panel, not the tab.
folder :: String -> String -> String -> String
folder a b mark = gradient a b
  ++ path b "M.5 4Q.5 2 2.5 2H6L8 4H13.5Q15.5 4 15.5 6V12Q15.5 14.5 13.5 14.5H2.5Q.5 14.5 .5 12Z"
  ++ path "fff8ec" "M2 4H6L7.5 5.5H14V9H2Z"
  ++ path "gradient" "M.5 7Q.5 5.5 2 5.5H7L9 4.5H14Q15.5 4.5 15.5 6V12.5Q15.5 14.5 13.5 14.5H2.5Q.5 14.5 .5 12.5Z"
  ++ mark

plainFolder, file, clock, book, cube, gear, database, terminal, lock, picture, paper :: String
plainFolder = folder "ffda7b" "e59a31" ""
file = gradient "d7e0eb" "8fa4bc" ++ page "gradient" "f5f9ff"
  ++ stroke "1.25" "526783" "M5 9H11M5 12H9"
paper = path "527cad" "M2 2Q2 1 3 1H14V15H3Q2 15 2 14Z"
  ++ rect "bed6ef" 4 1 10 14 1 ++ stroke "1.2" "284e72" "M6.5 5H12M6.5 8H12M6.5 11H10"

clock = stroke "1.65" "24ac9a" "M2 6A6.25 6.25 0 1 1 2.25 10.5"
  ++ path "24ac9a" "M.5 2.5Q.5 2 1 2.4L4.8 6.2Q5.2 6.7 4.6 6.7H1.2Q.5 6.7 .5 6Z"
  ++ stroke "1.55" "24ac9a" "M8 4.5V8L10.6 9.6"
book = path "2478ba" "M.5 3Q4 2 8 4Q12 2 15.5 3V14Q12 13 8 15Q4 13 .5 14Z"
  ++ path "74c9ff" "M1.5 1.8Q4 .9 7.4 3V12.9Q4 11 1.5 11.8Z"
  ++ path "a5e0ff" "M8.6 3Q12 1 14.5 1.8V11.8Q12 11 8.6 12.9Z"
  ++ path "f26851" "M10 2.3L13 1.5V8L11.5 6.8L10 8Z"
cube = path "9160d7" "M1 4L8 .5L15 4V12L8 15.5L1 12Z"
  ++ path "6c43b2" "M8 7.6L15 4V12L8 15.5Z"
  ++ path "d9b8ff" "M1 4L8 .5L15 4L8 7.6Z" ++ path "ac75ed" "M4 2.5L6 1.5L13 5V8.5L11 9.5V6Z"
gear = path "47afbf" "M6.5 1H9.5L10 3L11.5 3.7L13.5 3L15 5.6L13.4 7V9L15 10.4L13.5 13L11.5 12.3L10 13L9.5 15H6.5L6 13L4.5 12.3L2.5 13L1 10.4L2.6 9V7L1 5.6L2.5 3L4.5 3.7L6 3Z"
  ++ dot "215369" "8" "8" "3.4" ++ dot "b2f2f5" "8" "8" "1.85"
database = path "3085c8" "M1.5 4H14.5V12Q14.5 15 8 15T1.5 12Z"
  ++ stroke "1.2" "8ddafb" "M2 5Q8 8.8 14 5M2 9Q8 12.8 14 9"
  ++ "<ellipse fill='#62c8f5' cx='8' cy='3.5' rx='6.5' ry='2.5'/>"
terminal = rect "3c6571" 0 2 16 12 2 ++ line "91f8c0" "M3.3 5L6.4 8L3.3 11M8.5 11H12.5"
lock = stroke "2" "bf8232" "M4.5 8V5C4.5 .5 11.5 .5 11.5 5V8" ++ gradient "ffd672" "ec9e2c"
  ++ rect "gradient" 2 7 12 8 2 ++ dot "794017" "8" "10.4" "1.35" ++ line "794017" "M8 11V12.5"
picture = gradient "54caba" "129484" ++ rect "gradient" 1 1 14 14 3 ++ dot "ffed8b" "11" "5" "1.8"
  ++ path "e1fff5" "M2 12L5.6 6.5L9 10.5L11.2 8.5L14 12.5Q14 13 13 13H3Q2 13 2 12Z"

page :: String -> String -> String
page c fold = path c "M2 3Q2 1 4 1H9L14 6V13Q14 15 12 15H4Q2 15 2 13Z"
  ++ path fold "M9 1V4.5Q9 6 10.5 6H14Z"

license, archive, vector, sound, video, sheet, pdf, typeface, settings, shield, make :: String
license = line "c5862a" "M8 1.5V14M5 14H11M2 4H14"
  ++ stroke "1" "ce922c" "M1 9.5L3.5 4L6 9.5M10 9.5L12.5 4L15 9.5"
  ++ path "efac37" "M.5 9H6.5A3 3 0 0 1 .5 9M9.5 9H15.5A3 3 0 0 1 9.5 9"
archive = page "f2ae46" "ffe19b" ++ path "814b23" "M5 1H7V3H5ZM7 3H9V5H7ZM5 5H7V7H5ZM7 7H9V9H7Z"
  ++ rect "814b23" 5 9 5 4 1 ++ rect "ffe4a4" 6 11 3 1 0
vector = stroke "1.25" "dc8526" "M3 13Q3 3 13 3H3V13"
  ++ rect "ed8e22" 1 1 4 4 1 ++ rect "ed8e22" 11 1 4 4 1 ++ rect "ed8e22" 1 11 4 4 1
sound = path "dc568e" "M5 3L14.5 1V11H12.5V5L7 6.2V12.5H5Z"
  ++ dot "ec729e" "4.2" "12" "2.8" ++ dot "ec729e" "11.7" "10.6" "2.8"
video = gradient "ca95f9" "8c56ce" ++ rect "gradient" 0 2 16 12 3
  ++ path "ffffff" "M6 5Q6 4.5 6.6 4.8L11.2 7.6Q11.9 8 11.2 8.4L6.6 11.2Q6 11.5 6 11Z"
sheet = rect "2c9f70" 1 1 14 14 2 ++ rect "acedd1" 3 3 10 2 0
  ++ stroke "1.2" "effff6" "M3.5 8H12.5M3.5 11.5H12.5M7 6.5V13"
pdf = page "df454b" "ffa692" ++ stroke "1.05" "ffffff" "M4 12C5 9 12 8 12 10C12 12 6 7 7 4C9 2 7 11 5 12Q4 13 4 12"
typeface = path "a379dd" "M.5 13L4 2H6.5L10 13H7.6L7 10.5H3.5L2.8 13ZM4 8.5H6.5L5.2 4.3Z"
  ++ stroke "1.45" "a379dd" "M10.6 7Q15 5.6 14.5 9V12.6M14.4 9.2Q10 8.8 10.8 11.5Q11.8 13.8 14.4 11.5"
settings = line "de506e" "M2 3H14M2 8H14M2 13H14"
  ++ concat [dot "e85173" x y "2" | (x,y) <- [("5","3"),("11","8"),("7","13")]]
shield = gradient "4dd2a8" "129772" ++ path "gradient" "M8 .5Q11 2.5 14.5 2.5C14.5 10 13 13 8 15.5C3 13 1.5 10 1.5 2.5Q5 2.5 8 .5Z"
  ++ stroke "1.8" "ffffff" "M5 7.7L7.2 10L11.4 5.7"
make = stroke "3" "be8350" "M3 13L10 6" ++ path "7c9db6" "M3 4L6 1Q9 0 12 3L15 6L12 9L10 7L9 7L6 4Z"
