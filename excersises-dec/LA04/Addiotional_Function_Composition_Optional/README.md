# Function Composition

### Function Composition in Haskell

Complete the following three exercises. Use GHCi to test your implementations and verify the expected results.

#### Exercise 1 – Composing Two Functions

Given the following function definitions:

```haskell
square x = x * x
addThree x = x + 3
```

**Tasks:**

1. Define a new function `f` using the function composition operator `(.)`.
2. Evaluate the test cases below.
3. Explain the order in which the two functions are applied.

**Test cases:**

| Expression | Expected result |
| ---------- | --------------- |
| `f 4`      | 49              |
| `f 0`      | 9               |
| `f 2`      | 25              |
| `f (-3)`   | 0               |

#### Exercise 2 – Composing Multiple Functions

Given the following additional function:

```haskell
half x = x `div` 2
```

**Tasks:**

1. Define a function `g` by composing `half`, `square` and `addThree`.
2. Evaluate the test cases below.
3. Show the intermediate results to explain the order of function application.

**Test cases:**

| Expression | Expected result |
| ---------- | --------------- |
| `g 5`      | 32              |
| `g 3`      | 18              |
| `g 0`      | 4               |
| `g 7`      | 50              |

#### Exercise 3 – Converting to Point-Free Style

Consider the following function:

```haskell
process xs = length (filter even xs)
```

**Tasks:**

1. Rewrite the function using the composition operator `(.)`, without explicitly naming the input parameter `xs`.
2. Test your implementation using the following test cases.
3. Explain how function composition makes the definition more concise.

**Test cases:**

| Input list          | Expected result |
| ------------------- | --------------- |
| `[1,2,3,4,5,6,7,8]` | 4               |
| `[1,3,5,7,9]`       | 0               |
| `[2,4,6,8]`         | 4               |
| `[]`                | 0               |
| `[0,-2,-1,3,4]`     | 3               |

**Additional challenge:** Can you rewrite the following function in point-free style?

```haskell
sumOfSquares xs = sum (map (^2) xs)
```