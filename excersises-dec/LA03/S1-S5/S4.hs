

contains :: Eq a => a -> [a] -> Bool
contains _ [] = False
contains n (x:xs) = if n == x then True else contains n xs 