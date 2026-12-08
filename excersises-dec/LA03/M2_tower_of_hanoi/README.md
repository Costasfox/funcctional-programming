# \[M2] Tower of Hanoi

&#x20;

#### Problem Introduction: The Tower of Hanoi

The **Tower of Hanoi** is a classic mathematical puzzle invented by French mathematician Édouard Lucas in 1883. It serves as one of the most famous examples used in computer science to teach the concept of **recursion**.

#### The Setup

The puzzle consists of three pegs (often labeled A, B, and C) and a stack of n disks of different sizes, arranged in increasing size from top to bottom on the first peg.

#### The Objective

Your goal is to move the entire stack of disks from the starting peg to the destination peg, using the auxiliary peg as temporary storage.

#### The Rules

To solve the puzzle, you must strictly follow three rules:

* 🟢 **Rule 1:** Only one disk can be moved at a time.
* 🟢 **Rule 2:** Each move consists of taking the upper disk from one of the stacks and placing it on top of another stack.
* 🟢 **Rule 3:** No larger disk may be placed on top of a smaller disk.

#### The Challenge

The minimum number of moves required to solve a Tower of Hanoi puzzle with n disks is $$2^n - 1$$ .In this exercise, you will write a program that prints the exact sequence of steps required to solve the puzzle for any given number of disks. Your solution should ideally leverage a **divide-and-conquer** recursive approach to break the problem down into smaller sub-problems.

&#x20;

The picture below shows an instance of 3 pegs and 3 discs.

<figure><img src="https://4176134073-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fh7TaE95oHiqyyd6yRfoJ%2Fuploads%2FIsVIpXjCLGhYHMdCkYyb%2Fimage.png?alt=media&amp;token=566e9098-4f55-4439-a7c4-f84d9d7ee132" alt=""><figcaption></figcaption></figure>

#### Problem Statement

Write a function hanoi in Haskell the creates solutions to the problem. The input is the number of discs, the peg the discs start on and the peg they should end up on. The output is a list of moves, where each move is the number of a disc, the peg it starts on and the peg it ends up on.

The arguments hanoi takes are :

<p align="center"><strong>hanoi</strong>   <em>Num_discs_to_move</em> <em>From_peg    To_peg</em></p>

The above problem shown in the figure can be described by

<p align="center">hanoi  3 1 3</p>

&#x20;

Let’s have a second simper example. If we have only 2 discs A and B (assume A < B), and we like to move them from peg 1 to peg 2, then

hanoi 2 1 2 would produce output \[(1, 1, 3), (1, 1, 2), (1, 3, 2)]

Explanations:

1 1 3 : Move disc A from 1 to 3

1 1 2 : Move disc B from 1 to 2

1 3 2 : Move disc A from 3 to 2

#### The Recursion Idea

We can decompose the moving of n discs from the source peg to the target peg as two steps:

1. Move the top n - 1 discs to the auxilary peg
2. Move the bottom disc to the target disc
3. Move n - 1 discs from the auxilary to the target.

To put it as recursions, it will be

{% code expandable="true" %}

```haskell
hanoi n from to = hanoi (n - 1) from auxilary 
                  + (hanoi 1 from to) 
                  + hanoi (n - 1) auxilary to 
```

{% endcode %}

&#x20;And

```
hanoi 1 from to
```

is the base case

#### The Auxilary Peg

Among the three pegs, two are the source and target pegs, the other peg will be used as the auxilary peg. The auxilary peg is not provided as the function argument because it can be derived from the source and target pegs.

Observing that the sum of the three peg number adds to 6, you can get the number of of the Auxilary Peg as follows

{% code expandable="true" %}

```haskell
auxilary = 6 - from - to
```

{% endcode %}

#### Suggestions:

* Use recursion! (so solve a small problem)
* You might want to us a tuple of lists for each (one list for each peg) as a structure to store the whereabouts of the discs
* Implement the Base Case: Start by defining the base case for moving a single disk.
* Recursive Case: Use recursion to solve Hanoi by moving n-1 disks from the from peg to the auxiliary peg (i.e. the one that is not the starting or ending peg). You can think of the pegs as from, aux, and to (with the aim moving the whole stack from from to to). So the recursive case needs to
* move n-1 discs from from to aux and
* the largest disc directly to to followed by
* moving the n-1 discs from aux to to.
* Maybe play around with a few examples on paper?
* Try with 2 and 3 discs to start with, but theoretically towers of Hanoi can be solved with any number of discs on 3 pegs (the recursion might run out of various stack spaces and obviously will take very long if the number gets very large).
* You need to calculate the spare(aux) peg.

## Challenge yourself

* Extend the output to also return the total number of moves needed. The output would be a tuple with the list above and the number of moves, i.e. type (\[a], Int).
* Can you write a towers of Hanoi function for a larger number of pegs? E.g. 4? Or even a number that would be an additional input?
* If you counted numbers of moves, does it get easier with more pegs?