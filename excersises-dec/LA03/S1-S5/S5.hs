

    --Recursive Merge
    merge :: [Int] -> [Int] -> [Int]
    merge xs [] = xs
    merge [] ys = ys
    merge (x:xs) (y:ys)
        | x <= y = x : merge xs (y:ys)
        | otherwise = y : merge (x:xs) ys

    -- Recursive MergeSort
    mergeSort :: [Int] -> [Int]
    mergeSort [] = []
    mergeSort [x] = [x]
    mergeSort xs = merge (mergeSort left) (mergeSort right)
        where
            (left,right) = splitAt (length xs `div` 2) xs

    --Explanation
    -- mergeSort splits the list in half using splitAt
    -- It recursively sorts the two halves
    -- merge merges the two sorted lists
    -- Base cases stop the recursion

    --Complexity
    -- Time: O(n log n)
    -- Auxiliary space: typically O(n) for classic Merge Sort