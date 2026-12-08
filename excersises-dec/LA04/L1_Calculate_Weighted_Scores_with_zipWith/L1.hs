

weightedScoresLambda :: [Double] -> [Double] -> [Double]
weightedScoresLambda =
    zipWith (\cw ex-> 0.4 * cw + 0.6 * ex)