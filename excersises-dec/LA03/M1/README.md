# \[M1] The Collatz Conjecture

#### **Collatz Conjecture Sequence**

#### **Background**

The **Collatz conjecture** is a famous unsolved problem in mathematics:

For a given positive integer n:

1. If n is **1**, stop.
2. If n is **even**, divide it by 2: n → n / 2.
3. If n is **odd**, multiply by 3 and add 1: n → 3\*n + 1.

The conjecture states that **repeating this process always eventually reaches 1** for any positive integer.

### **Problem Statement**

Write a Haskell function that generates the Collatz sequence for a given number.

??? represents your own work.

#### **Step 1: Function signature**

```hs
collatz :: ???
```

* Input: a positive integer number (use the Integral type class)
* Output: a list of integers representing the Collatz sequence starting from n and ending at 1.

#### **Step 2: Recursive definition (hint)**

Use recursion:

```
collatz 1 = [1]  -- base case
collatz n = ???  -- recursive step
```

* If n is **even**, next is n / 2 (Hint: use **div**)
* If n is **odd**, next is 3 \* n + 1

#### **Write you .hs script**

Write your collatz function in collatz.hs file

If you are going to test your functions using ghc compiler or on online platoforms, you need to write a main() function and print the output , for example:

```hs
main :: IO ()
main = do
    print (collatz 6)
```

If you only want to test your function in ghci, you can skip that and loading the script in ghci

{% code expandable="true" %}

```
ghci> :load collatz.hs
ghci> print $ collatz 6
```

{% endcode %}

If you want to use both the ghc and the ghci, you need to add the following module declaration at the beginning of your script

{% code expandable="true" %}

```hs
module Main where
```

{% endcode %}

#### **Test Cases**

```
collatz 6
-- [6,3,10,5,16,8,4,2,1]
 
collatz 13
-- [13,40,20,10,5,16,8,4,2,1]
```

#### **Hints**

1. You can check if a number is even with:

```hs
even n
odd n
```

2\. As this is a recursion with conditional branches, you can use guards (|) or if then else to differentiate between the even and odd cases.

The following is an example using guards:

```hs
collatz n = 
    | even n = ???
    | otherwise = ???
```