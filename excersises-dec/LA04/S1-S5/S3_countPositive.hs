

countPositive:: [Int] -> Int
countPositive [] = 0
countPositive xs =
    foldl (\acc x -> if x > 0 then acc + 1 else acc) 0 xs 
