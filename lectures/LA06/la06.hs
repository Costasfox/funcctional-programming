import Text.Printf (printf)
-- import Text.XHtml (content)
import Data.Char (toUpper)

import System.Environment (getArgs)

applyDiscount :: Double -> Double -> Double
applyDiscount price discount = price - (price * discount / 100)


product1 :: String -> Double -> String
product1 product price =
    printf "Product: %s | Price: %.2f EUR" product price


-- main :: IO ()
-- main = do 
--     -- putStr "Final Price: "
--     -- print (applyDiscount 100 20)
--     putStrLn ("Final Price: " ++ show (applyDiscount 100 20) ++ " EUR")
--     putStrLn "Calculation Complete!"
--     putStrLn "Enter a letter:"
--     letter <- getChar
--     putChar letter



safeReadInt :: String -> Maybe Int
safeReadInt input = 
    case reads input of
        [(number, "")] -> Just number
        _              -> Nothing


-- main :: IO ()
-- main = do
--     putStrLn "Enter a text: "
--     content <- getContents
--     let totalLines = length (lines content)
--     print totalLines


-- main :: IO ()
-- main = do 
--     --Create a File
--     writeFile "la06_note.txt" "Hello Kostas\n"

--     --Add another line
--     appendFile "la06_note.txt" "Learning Haskell\n"

--     --Read the file
--     content <- readFile "la06_note.txt"

--     --Display
--     putStrLn content


-- main :: IO ()
-- main = do 
--     content <- getContents
--     putStr (map toUpper content)

-- main :: IO ()
-- main = do

--     putStrLn "Enter two names: "
--     name <- sequence [getLine,getLine]

--     putStrLn "You entered: "
--     mapM_ print name


main :: IO ()
main = do
    
    args <- getArgs

    putStrLn "Arguments received: "

    mapM_ putStrLn args
