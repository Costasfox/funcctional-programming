

hanoi :: Int -> Int -> Int -> [(Int, Int, Int)]
hanoi 1 from to = [(1, from, to)] --basse case
-- recursive case
hanoi n from to = 
    hanoi (n-1) from aux
    ++ [(n, from, to)] --move big disc to destination
    ++ hanoi (n-1) aux to  --discs above
    where
        aux = 6 - from - to