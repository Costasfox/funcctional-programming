

sumOfEvenSquares :: [Int] -> Int
sumOfEvenSquares xs = 
    foldl (+) 0 (map (^2) (filter even xs))
