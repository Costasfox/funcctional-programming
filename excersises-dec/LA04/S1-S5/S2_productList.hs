

productList :: [Int] -> Int
productList [] = 1
productList (x:xs) =
    foldl (*) x xs