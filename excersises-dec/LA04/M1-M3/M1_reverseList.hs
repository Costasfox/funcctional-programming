
reverseList :: [a] -> [a]
reverseList [] = []
reverseList xs = 
    foldl (\acc x -> x : acc ) [] xs