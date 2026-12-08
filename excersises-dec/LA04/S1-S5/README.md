# S1\~S5

Try implementing the following using higher-order functions, currying, and composition:

### S1 – Even Squares: `sumOfEvenSquares`

**Objective:** Practise combining `filter`, `map` and `fold` to process a list.

Write a function with the following type signature:

```haskell
sumOfEvenSquares :: [Int] -> Int
```

The function should:

1. Use `filter` to select only the even numbers from the input list.
2. Use `map` to calculate the square of each selected number.
3. Use a fold function to calculate the sum of all the squared numbers.

**Requirements:**

* Use `filter`, `map` and `foldl` or `foldr`.
* Do not use the built-in `sum` function.
* Return `0` when the input list is empty or contains no even numbers.

**Test cases:**

| Input             | Expected output |
| ----------------- | --------------- |
| `[1, 2, 3, 4, 5]` | `20`            |
| `[2, 4, 6]`       | `56`            |
| `[1, 3, 5, 7]`    | `0`             |
| `[]`              | `0`             |
| `[-2, -3, 4]`     | `20`            |
| `[0, 2, -4]`      | `20`            |

### S2 Product of a List: `productList`

**Objective:** Practise using `foldl` to process a list.

Write a function with the following type signature:

```haskell
productList :: [Int] -> Int
```

The function should calculate the product of all integers in the input list.

**Requirements:**

1. Use `foldl` to calculate the product.
2. Do not use the built-in `product` function.
3. Return `1` for an empty list.

**Test cases:**

| Input          | Expected output |
| -------------- | --------------- |
| `[1, 2, 3, 4]` | `24`            |
| `[2, 5, 3]`    | `30`            |
| `[-2, 3, 4]`   | `-24`           |
| `[5]`          | `5`             |
| `[]`           | `1`             |

### S3 Count Positive Numbers: `countPositive`

**Objective:** Understand how a fold can maintain an accumulator.

Write a function with the following type signature:

```haskell
countPositive :: [Int] -> Int
```

The function should count how many positive numbers (greater than zero) appear in the input list.

**Requirements:**

1. Use `foldl` or `foldr`.
2. Use an accumulator to maintain the number of positive elements encountered.
3. Do not use `length`, `filter` or `sum`.

**Test cases:**

| Input               | Expected output |
| ------------------- | --------------- |
| `[1, -2, 3, 4, -5]` | `3`             |
| `[0, 0, 0]`         | `0`             |
| `[-1, -2, -3]`      | `0`             |
| `[5, 10, 15]`       | `3`             |
| `[]`                | `0`             |

### S4 – Pipeline Processing: `sumOfEvens`

**Objective:** Practise function composition using the `(.)` operator.

Write a function with the following type signature:

```haskell
sumOfEvens :: [Int] -> Int
```

The function should:

1. Filter the input list to retain only even numbers.
2. Calculate the sum of the remaining numbers.
3. Use function composition (`.`) to combine the operations.

**Requirements:**

* Use `filter` to select even numbers.
* Use `sum` to calculate their total.
* Use the function composition operator `(.)`.
* Do not explicitly name the input parameter in your function definition (point-free style).

**Test cases:**

| Input                | Expected output |
| -------------------- | --------------- |
| `[1, 2, 3, 4, 5, 6]` | `12`            |
| `[2, 4, 6, 8]`       | `20`            |
| `[1, 3, 5, 7]`       | `0`             |
| `[]`                 | `0`             |
| `[-2, -3, 4, 5]`     | `2`             |
| `[0, -2, 2]`         | `0`             |

**Additional challenge:** Can you extend the pipeline to calculate the sum of the squares of all even numbers, using function composition?

### S5 – Partially Applied Scaling: `scaleAll`

**Objective:** Understand partial application and how functions can be passed as arguments to higher-order functions.

Write a function with the following type signature:

```haskell
scaleAll :: [Double] -> [Double]
```

The function should multiply every element in the input list by `2.5`.

**Requirements:**

1. Use `map` to process every element in the list.
2. Use partial application of the multiplication operator (`*`).
3. Do not define an additional helper function.
4. Return an empty list when the input list is empty.

**Test cases:**

| Input             | Expected output     |
| ----------------- | ------------------- |
| `[1.0, 2.0, 3.0]` | `[2.5, 5.0, 7.5]`   |
| `[0.0, 4.0, 8.0]` | `[0.0, 10.0, 20.0]` |
| `[-2.0, -4.0]`    | `[-5.0, -10.0]`     |
| `[1.5, 2.5]`      | `[3.75, 6.25]`      |
| `[]`              | `[]`                |

**Additional challenge:** Modify the function to accept the scaling factor as an additional argument:

```haskell
scaleAllBy :: Double -> [Double] -> [Double]
```

For example, scaling `[1.0, 2.0, 3.0]` by `3.0` should produce `[3.0, 6.0, 9.0]`.