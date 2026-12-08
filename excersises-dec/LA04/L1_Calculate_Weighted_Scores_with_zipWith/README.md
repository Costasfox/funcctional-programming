# L1 Calculate Weighted Scores with zipWith

using Three Methods

### Calculate Weighted Scores using Three Methods with zipWith

**Objective:** Combine `zipWith` with partially applied functions.

A lecturer wants to calculate students' weighted assessment scores. Each student has two marks:

* Coursework mark: 40% of the final score.
* Examination mark: 60% of the final score.

Write a function with the following type signature:

```haskell
weightedScores :: [Double] -> [Double] -> [Double]
```

$$\text{Score} = 0.4 \times \text{Coursework} + 0.6 \times \text{Examination}$$

**Requirements:**

1. Use `zipWith`.
2. Define or use a suitable combining function.
3. Do not use explicit recursion.

#### Method 1 Using a lambda expression with zipWith

Write the combining function using a lambda expression directly inside `zipWith`

{% code expandable="true" %}

```haskell
weightedScoresLambda :: [Double] -> [Double] -> [Double]
```

{% endcode %}

#### Method 2 Using map and partially applied functions

1. Define the functions as follows:

<pre class="language-hs"><code class="lang-hs"><strong>weightedScoresMap :: [Double] -> [Double] -> [Double]
</strong>weightedScoresMap coursework examination =
    zipWith (+)
        ???
</code></pre>

2. Use **map** with partial appliied functions of weights for the two lists

#### Method 3 Using repeat and partially applied functions

1. Write a function scaleByFactor using zipWith and repeat

{% code expandable="true" %}

```
scaleByFactor :: Double -> [Double] -> [Double]
scaleByFactor factor = zipWith ???
```

{% endcode %}

2. Use **scaleByFactor** and **zipWith** to implement the weight score function

{% code expandable="true" %}

```hs
weightedScoresRepeat :: [Double] -> [Double] -> [Double]
weightedScoresRepeat coursework examination =
    zipWith (+)
        ???
```

{% endcode %}

#### **Test cases:**

| Coursework     | Examination    | Expected output      |
| -------------- | -------------- | -------------------- |
| `[80, 70, 60]` | `[90, 80, 70]` | `[86.0, 76.0, 66.0]` |
| `[50, 60]`     | `[70, 80]`     | `[62.0, 72.0]`       |
| `[100]`        | `[50]`         | `[70.0]`             |
| `[80, 90]`     | `[60]`         | `[68.0]`             |
| `[]`           | `[70, 80]`     | `[]`                 |