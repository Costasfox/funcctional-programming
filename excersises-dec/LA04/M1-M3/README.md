# M1\~M3

### M1 Reverse a List using Fold: `reverseList`

**Objective:** Understand how the accumulator can be used to construct a new list.

Write a function with the following type signature:

```haskell
reverseList :: [a] -> [a]
```

The function should reverse the order of elements in the input list.

**Requirements:**

1. Use `foldl` or `foldr`.
2. Do not use the built-in `reverse` function.
3. Your implementation should work with different element types.

**Test cases:**

| Input             | Expected output |
| ----------------- | --------------- |
| `[1, 2, 3, 4]`    | `[4, 3, 2, 1]`  |
| `['a', 'b', 'c']` | `"cba"`         |
| `[10]`            | `[10]`          |
| `[]`              | `[]`            |

### M2 Analyse a List of Numbers Using `map`, `filter` and `fold`

**Objective:** Understand how `map`, `filter` and `foldl` can be combined to process lists in a functional programming style.

#### Problem

Given a list of integers, write a function that:

1. Uses `filter` to select only the positive numbers.
2. Uses `map` to square each selected number.
3. Uses `foldl` to calculate the sum of the squared numbers.

Write a function with the following type signature:

```haskell
sumOfPositiveSquares :: [Int] -> Int
```

#### Requirements

1. Use `filter` to remove zero and negative numbers.
2. Use `map` to calculate the square of each remaining number.
3. Use `foldl` to calculate the sum.
4. Do not use explicit recursion.
5. Do not use list comprehensions.

#### Examples

```haskell
sumOfPositiveSquares [1, -2, 3, 4]
-- 26

sumOfPositiveSquares [-1, -2, -3]
-- 0

sumOfPositiveSquares [2, 5, 0, -3]
-- 29
```

#### Challenge

Can you rewrite your solution using function composition (`.`) to avoid explicitly naming the intermediate lists?

### M3 – Custom Sorting by Age: `sortByAge`

**Objective:** Practise using `sortBy` and custom comparison functions.

Given a list of tuples representing people, where each tuple contains a person's name and age:

```haskell
[(String, Int)]
```

Write a function with the following type signature:

```haskell
sortByAge :: [(String, Int)] -> [(String, Int)]
```

The function should sort the people from **oldest to youngest**.

**Requirements:**

1. Use `sortBy` from the `Data.List` module.
2. Define a custom comparison function using `compare`.
3. Compare the ages rather than the names.
4. Preserve all the original names and ages.

**Test cases:**

```haskell
test1 =
    [("Alice", 25), ("Bob", 32), ("Charlie", 19)]

test2 =
    [("David", 45), ("Emma", 28),
     ("Frank", 60), ("Grace", 35)]

test3 =
    [("Alice", 20), ("Bob", 20), ("Charlie", 20)]

test4 = []

test5 =
    [("Tom", 18), ("Jerry", 65), ("Spike", 40)]
```

**Expected outputs:**

| Test              | Expected output                                        |
| ----------------- | ------------------------------------------------------ |
| `sortByAge test1` | `[("Bob",32),("Alice",25),("Charlie",19)]`             |
| `sortByAge test2` | `[("Frank",60),("David",45),("Grace",35),("Emma",28)]` |
| `sortByAge test3` | `[("Alice",20),("Bob",20),("Charlie",20)]`             |
| `sortByAge test4` | `[]`                                                   |
| `sortByAge test5` | `[("Jerry",65),("Spike",40),("Tom",18)]`               |

**Additional challenge:** What happens when two people have the same age? Can you modify the comparison function to sort people of the same age alphabetically by name?