
--1. zipWith + lamda
weightedScoresLambda :: [Double] -> [Double] -> [Double]
weightedScoresLambda =
    zipWith (\cw ex-> 0.4 * cw + 0.6 * ex)



--2. map
weightedScoresMap :: [Double] -> [Double] -> [Double]
weightedScoresMap cw ex =
    zipWith (+) (map (*0.4) cw) (map (*0.6) ex)


--3. help function
scaleByFactor :: Double -> [Double] -> [Double]
scaleByFactor a b =
    zipWith (*) (repeat a) b

--main  function
weightedScoresRepeat :: [Double] -> [Double] -> [Double]
weightedScoresRepeat cw ex =
    zipWith (+) (scaleByFactor 0.4 cw) (scaleByFactor 0.6 ex)