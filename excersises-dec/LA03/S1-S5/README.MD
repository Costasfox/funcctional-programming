# \[S1-5]

#### S1 Calculate the sum of squares of a list of numbers using recursive functions

Hint : following the Sum of a List example in the lecture

Try to understand how to replace loops with recursions in Haskell&#x20;

#### S2 : Calculate a Tribonacci sequence using recursive functions.

Try to output a sequence of a Tribonacci sequence using recursive functions.

Similar to Fibonacci, a Tribonacci sequence is defined as follows:

*T*(*n*) = *T*(*n* − 1) + *T*(*n* − 2) + *T*(*n* − 3) for *n* ≥ 3,&#x20;

with *T*(0) = 0 and *T*(1) = *T*(2) = 1

You should see a sequence like 0, 1, 1, 2, 4, 7, 13, 24, 44, 81, ...

Hint: following the Fibonacci example in the lecture

#### S3 Recursive reverve

Write a recursive function `myReverse :: [a] -> [a]` that reverses a list using pattern matching and list concatenation (`++`).

{% code expandable="true" %}

```hs
 myReverse :: [a] -> [a]
```

{% endcode %}

#### S4 Check whether a list contains an element

```hs
contains :: Eq a => a -> [a] -> Bool
```

#### S5 : Run and explain the Merge sort code in the lecture

Try to run the Merge sort code provided in the lecture.

You need to split the list in the middle.

Explain how the code works.

Try to estimate its space and time complexity.