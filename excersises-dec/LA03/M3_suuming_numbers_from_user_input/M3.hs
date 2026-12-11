import Data.Char (isDigit)



isDigits :: String -> Bool
isDigits x
    | all isDigit x && not (null x) = True
    | otherwise = False


readNumbers :: Int -> IO Int
readNumbers total = do
    putStr "Enter a number: "
    input <- getLine
    

    if isDigits input
        then readNumbers (total + (read input :: Int))
        else return total

main :: IO ()
main = do
    total <- readNumbers 0
    putStrLn ("Sum: " ++ show total)
