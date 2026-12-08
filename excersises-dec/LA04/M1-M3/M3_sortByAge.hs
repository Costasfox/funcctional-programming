import Data.List (sortBy)


sortByAge :: [(String, Int)] -> [(String, Int)]
sortByAge  = sortBy (\ (_, a) (_, b) -> compare b a )