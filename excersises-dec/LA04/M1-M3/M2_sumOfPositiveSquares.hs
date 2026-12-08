

sumOfPositiveSquares :: [Int] -> Int
sumOfPositiveSquares [] = 0
sumOfPositiveSquares xs=
    foldl (+) 0 (map (^2) (filter (>0) xs))