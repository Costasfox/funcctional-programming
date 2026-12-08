

countPositive:: [Int] -> Int
countPositive (x:xs) =
    foldl (\acc x -> acc + x ) 0 xs
