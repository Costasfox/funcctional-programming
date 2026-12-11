

collatz :: Integral a => a -> [a]
collatz 1 = [1]
collatz n
    | n `mod` 2 == 0 = n : collatz (n `div` 2)
    | otherwise = n : collatz (n * 3 + 1)
