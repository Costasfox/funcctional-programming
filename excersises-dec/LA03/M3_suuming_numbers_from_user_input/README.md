# \[M3] Summing Numbers from User Input

### Objective

Write a Haskell program that repeatedly reads input from the user and calculates the sum of the numbers entered. The program stops when the input contains any character that is not a digit (`0`–`9`).

### Requirements

1. Display a prompt asking the user to enter a number.
2. Read the input as a string using `getLine`.
3. Check whether **every character in the input is a digit**.
4. If the input contains only digits, convert it to an integer, add it to the running total, and prompt for the next number.
5. If the input contains any non-digit character, stop reading input and display the final sum.
6. An empty string is not a valid number and should terminate the program.

### Example execution

```
Enter a number: 12
Enter a number: 25
Enter a number: 8
Enter a number: 10abc
Sum: 45
```

### Tasks

**Task 1 — Validate the input**

Write a function:

```haskell
isDigits :: String -> Bool
```

It should return `True` if the string is non-empty and every character is a digit.

Examples:

```haskell
isDigits "123"   -- True
isDigits "12a"   -- False
isDigits ""      -- False
isDigits "12 3"  -- False
```

Hint: Consider using `all` and `Data.Char.isDigit`.

**Task 2 — Read and process input**

Write a **recursive** function that:

* takes the running total as an argument;
* reads a line from the user;
* adds valid numbers to the total;
* returns the total when invalid input is entered.

**Task 3 — Complete the program**

Write `main` to start with a total of `0` and print the final sum after the input loop terminates.

**Extension**

Modify the program to accept negative integers, such as `-12`, while still rejecting inputs such as `12a`, `--5` and `3-4`.