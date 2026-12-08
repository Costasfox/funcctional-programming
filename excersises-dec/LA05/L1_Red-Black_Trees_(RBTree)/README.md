# \[L1] Red-Black Trees (RBTree)

A **Red–Black Tree** is a type of **self-balancing binary search tree** that guarantees efficient operations such as **search, insertion, and deletion**, each running in **O(log n)** time.

Each node in a Red–Black Tree is assigned a **colour**, either **Red** or **Black**, and the tree maintains balance by enforcing the following rules:

1. Every node is either **Red** or **Black**.
2. The root is always **Black**.
3. The leaves (Nil) are always **Black**.
4. No Red node can have a Red parent (i.e. **no two Red nodes are adjacent**).
5. Every path from the root to a leaf contains the **same number of Black nodes**.

Among the above rules, **rule 4 and 5** are the most fundamental.

These rules ensure that the tree never becomes too unbalanced, because the longest root-to-leaf path can be no more than twice the shortest root-to-leaf path - every path has the same number of black nodes and you can only have 0 to 1 red node between two black nodes.

During insertion, new nodes are initially coloured **Red** and the tree is then adjusted using **recolouring/(colour flipping) and rotations** to restore these properties.

Both **AVL Trees** and **Red–Black Trees** are types of **self-balancing binary search trees.** They use the **same types of rotations** to restore balance after insertions and deletions.

### **Exercise Overview**

In this exercise, you will complete five tasks using the provided helper code to implement a Red–Black tree in Haskell.

First, examples of Red–Black trees are presented, and the operations required to maintain balance during insertion—namely recolouring (colour flipping) and rotations—are introduced.

The six tasks then follow, beginning with the definition of the RBTree, and progressing through colour flipping, rotations, insertion, and finally tree traversal, each supported by helper code.

You are expected to write your own code using the provided hints and to create a working implementation of a classical Red–Black tree.

#### **Graphical Notations**

<figure><img src="https://4176134073-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fh7TaE95oHiqyyd6yRfoJ%2Fuploads%2FfQgMoIdCY4jzaDtGQiyh%2FRBTree_notation.png?alt=media&amp;token=f0c6cdc7-0065-4710-8cc0-f3d0fac48d81" alt="" width="375"><figcaption></figcaption></figure>

<p align="center">Figure 1 Graphical notations</p>

#### **Examples**

The following is a valid Red-Black Tree:

<figure><img src="https://4176134073-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fh7TaE95oHiqyyd6yRfoJ%2Fuploads%2FrwGVnEMwxP4UCN8tKCkA%2FRBTree.png?alt=media&amp;token=e0e3e1c2-63be-438b-b77a-6dea888bce21" alt="" width="375"><figcaption></figcaption></figure>

<p align="center">Figure 2 A valid red-black tree</p>

If we insert a new node 7, as all new nodes are coloured as Red, it wil no longer be valid as Node 7's parent Node 6 is Red:

<figure><img src="https://4176134073-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fh7TaE95oHiqyyd6yRfoJ%2Fuploads%2F91glXrQLZB0yiWJCSXAf%2FRBTree_invalid.png?alt=media&amp;token=20dbed8c-4505-4fe7-ba69-8735f53290de" alt="" width="375"><figcaption></figcaption></figure>

<p align="center">Figure 3 A invalid red-black tree</p>

### **Rebalancing**

Red-Black Trees use recolouring/(colour flipping) and/or rotations to restore balance. We divide imblance into two categories:

#### **Category 1 : The Uncle is Red - Colour flipping**

When an uncle is red, we only need to change the colour of **the parent and the uncle from Red to Black**, and the colour of the **grandparent from Black to Red**. Then move up the tree to check for further violations.

As this colour flipping involves no rotations, fewer rotations are required by Red-Black trees, making it more efficient than AVLTrees.

<figure><img src="https://4176134073-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fh7TaE95oHiqyyd6yRfoJ%2Fuploads%2FcChYmx9aQoBy26q6Fvrf%2Frecolour.png?alt=media&amp;token=ccf28821-6496-4cc7-873f-85103be36a37" alt=""><figcaption></figcaption></figure>

<p align="center">Figure 4 Colour flipping cases when the uncle is Red</p>

#### **Category 2 : The Uncle is Black - Four cases of rotations**

When the uncle is black, we are using rotations that are very similar to AVLTree rotations.

We have the following four cases of rotations:

* **LEFT-LEFT - Right rotation**
* **RIGHT-RIGHT - Left rotation**
* **LEFT-RIGHT - Left–Right rotation** (double rotation)
* **RIGHT-LEFT - Right–Left rotation** (double rotation)

The essential rotation operations only include the **Left Rotation** and the **Right Rotation**. The Left-Right rotation and the Right-Left rotation are just double rotations.

Unlike in an AVL tree, node recolouring is required to satisfy the Red-Black tree rules to achieve **re-balancing**: &#x20;

1. **No two Red nodes are adjacent (Rule 4)**
2. **Each path contains the same number of black nodes (Rule 5)**.

All four cases are illustrated in the following diagram.

<figure><img src="https://4176134073-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fh7TaE95oHiqyyd6yRfoJ%2Fuploads%2FXBQobMHGjIffnShKxllU%2FRBTree_Rotations.png?alt=media&amp;token=ca71bb24-5978-4823-a56c-a071219120a6" alt=""><figcaption></figcaption></figure>

<p align="center">Figure 5 Four rotation cases when the uncle is Black</p>

**RBTree Construction Example**

An RBTree can be constructed by iteratively inserting nodes into an initially empty tree.

The following example demonstrates how to build an RBTree by inserting the elements \[8, 24, 5, 10, 15, 18] from left to right.

<figure><img src="https://4176134073-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fh7TaE95oHiqyyd6yRfoJ%2Fuploads%2FylkAtKmpbDEjXZjVKpQR%2FRBTreeBuildExample.png?alt=media&amp;token=ec20e23e-4a45-4183-87b1-9552c8c3ec82" alt=""><figcaption></figcaption></figure>

<p align="center">Figure 6 Building an example Red-Black Tree</p>

### **Tasks (1\~6)**

* Follow the instructions and hints to implement the Red–Black tree functions in Haskell.
* Complete Tasks 1–6.
* Work out the solution to the next Multiple Choice question in your test.
* You must not use RedBlackTree libraries from the Haskell standard library or any external library.

#### **The Colour Type**

```haskell
data Colour = Red | Black deriving (Show, Eq)
```

{% hint style="info" %}
**The percentages of the following tasks are for marking in a Test, not for marking in a Checked Point.**
{% endhint %}

#### **Task 1/6  RBTree Definition (10%)**

Define the **data structure** for a Red–Black Tree in Haskell using an **algebraic data type (ADT)**. The tree should represent:

* **Empty** represents NIL leaves.
* Each Node has a colour, left subtree, value, and right subtree.

**Hints**:

* Add a Colour field
* Try to learn from your AVLTree example.

Try to finish RBTree definition with the following template ( ??? represents you work).

```haskell
data RBTree a
    = ???
    | ???
    deriving (Show, Eq)
```

#### **Task 2/6: Category 1 Balancing with Colour-flipping (15%)**

**balance function signature**

First, we need to define the type of the balance function as follows:

```haskell
balance :: Ord a => RBTree a -> RBTree a
```

The **balance** function will handle both Category 1 (colour flipping) and Category 2 (rotations) cases through pattern matching.

You must place the definitions for all eight cases of **balance** together in one section, without inserting any other code between them; otherwise, this may result in a compile-time error.

For category 1, We have the same colour flipping for the four cases shown in Figure 4. We can use pattern matching to deal with them.

The following is an example of the LEFT-LEFT case colour flipping:

```haskell
-- Colour flipping
-- x@(Node Red _ _ _) gives you reference to the whole node as x
-- 
-- LEFT-LEFT case
--
--        g(Black)       g(Red)
--       / \            /  \
--     p(R) u(R)  ==>  p(B) u(B)
--     /  \            /  \
--   x(R)  pR        x(R)  pR
--
-- Example Code
balance (Node Black 
              (Node Red 
                    x@(Node Red _ _ _) 
                    pValue
                    pRight) 
              gValue 
              (Node Red uLeft uValue uRight)) = 
        Node Red 
              (Node Black 
                    x  
                    pValue
                    pRight) 
              gValue 
              (Node Black uLeft uValue uRight)
```

\
**Your Tasks: Implement the other three cases of Colour flipping in Category 1**

**The LEFT-RIGHT case (5%)**

**The RIGHT-LEFT case (5%)**

**The RIGHT-RIGHT case (5%)**

**Hints: (**??? represents your own work)

```haskell
-- Colour flipping
-- LEFT-RIGHT case
--
--        g(Black)       g(Red)
--       /  \            /   \
--     p(R) u(R)  ==>  p(B)  u(B)
--     / \            /  \   
--    pL  x(R)       pL x(R)
--
balance (Node Black 
              (Node Red pLeft pValue x@(Node Red _ _ _)) 
              gValue 
              (Node Red uLeft uValue uRight)) = ???
 
-- Colour flipping         
-- RIGHT-LEFT case
--
--    g(Black)          g(Red)
--   /   \              /   \
-- u(R)  p(R)   ==>   u(B)  p(B)
--      /  \                /  \
--    x(R)  pR            x(R)  pR
--
balance (Node Black 
              (Node Red uLeft uValue uRight)
              gValue
              (Node Red x@(Node Red _ _ _) pValue pRight)) = ???
 
-- Colour flipping 
-- RIGHT-RIGHT case
--
--    g(Black)           g(R)
--   /  \               /   \
--  u(R) p(R) ==>    u(B)  p(B)
--      /  \               /  \
--     pL  x(R)           pL x(R)
--
balance (Node Black 
              (Node Red uLeft uValue uRight)
              gValue
              (Node Red pLeft pValue x@(Node Red _ _ _))) = ???
```

\
**Testing of Colour Flipping**

Use the following code for testing of your Category 1 colour flipping **balance** code:

```haskell
-- Left Left Uncle Red
--     10(B)
--    /    \
--   5(R) 12(R)
--  /
-- 1(R)
--
-- Input:
-- balance t_leftleft_reduncle
-- Expected Output:
-- Node Red (Node Black (Node Red Empty 1 Empty) 5 Empty) 10 (Node Black Empty 12 Empty)
--
t_leftleft_reduncle = 
  Node Black
       (Node Red (Node Red Empty 1 Empty) 5 Empty)
       10
       (Node Red Empty 12 Empty)
 
-- Left Right Uncle Red
--     10(B)
--    /    \
--   1(R) 12(R)
--    \
--    5(R)
--
-- Input:
-- balance t_leftright_reduncle
-- Expected Output:
-- Node Red (Node Black Empty 1 (Node Red Empty 5 Empty)) 10 (Node Black Empty 12 Empty)
--
t_leftright_reduncle = 
  Node Black
       (Node Red Empty 1 (Node Red Empty 5 Empty))
       10
       (Node Red Empty 12 Empty)
 
-- Right Left Uncle Red
--     5(B)
--    /    \
--   1(R) 12(R)
--        /
--      10(R)
--
-- Input:
-- balance t_rightleft_reduncle
-- Expected Output:
-- Node Red (Node Black Empty 1 Empty) 5 (Node Black (Node Red Empty 5 Empty) 12 Empty)
--
t_rightleft_reduncle = 
  Node Black
       (Node Red Empty 1 Empty)
       5
       (Node Red (Node Red Empty 5 Empty) 12 Empty)
 
-- Right Right Uncle Red
--     5(B)
--    /    \
--   1(R) 10(R)
--           \
--          12(R)
--
-- Input:
-- balance t_rightright_reduncle
-- Expected Output:
-- Node Red (Node Black Empty 1 Empty) 5 (Node Black Empty 10 (Node Red Empty 12 Empty))
--
t_rightright_reduncle = 
  Node Black
       (Node Red Empty 1 Empty)
       5
       (Node Red Empty 10 (Node Red Empty 12 Empty))
 
main :: IO()
main = do
    print((balance t_leftleft_reduncle) )
    print((balance t_leftright_reduncle))
    print((balance t_rightleft_reduncle))
    print((balance t_rightright_reduncle))
 
```

**Expected output**

```
Node Red (Node Black (Node Red Empty 1 Empty) 5 Empty) 10 (Node Black Empty 12 Empty)
Node Red (Node Black Empty 1 (Node Red Empty 5 Empty)) 10 (Node Black Empty 12 Empty)
Node Red (Node Black Empty 1 Empty) 5 (Node Black (Node Red Empty 5 Empty) 12 Empty)
Node Red (Node Black Empty 1 Empty) 5 (Node Black Empty 10 (Node Red Empty 12 Empty))
```

#### **Task 3/6: Category 2 Balancing with Rotations (20%)**

For Category 2, the colour of the uncle is black. Under these circumstances, rotations are required. Similar to AVL trees, there are four rotation cases, as shown in Figure 5:

* **LEFT-LEFT (Right rotation)**&#x20;
* **LEFT-RIGHT (Left–Right double rotation)**&#x20;
* **RIGHT-LEFT(Right–Left double rotation)**&#x20;
* **RIGHT-RIGHT (Left rotation)**&#x20;

The left and right rotations in Red–Black trees are almost the same as in AVL trees, except that re-colouring is required after the rotation.

Due to the need for re-colouring, we do not design separate **rotateLeft** and **rotateRight** functions as we did for AVL trees. Instead, we use the **balance** function with pattern matching to handle the four rotation cases and bring the tree to its re-balanced state.

The following provides an example of the **balance** code for the **RIGHT-RIGHT** case.

You are expected to complete the remaining three cases of **balance** based on the provided hints.

**Examaple RIGHT-RIGHT case**

With a RIGHT-RIGHT case, a  **Left Rotation** is needed and shown as in the following figure.

<figure><img src="https://4176134073-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fh7TaE95oHiqyyd6yRfoJ%2Fuploads%2FPX6BAk6unHaardSnv6Sx%2Frotate_left.png?alt=media&amp;token=2f48fc46-59d5-4cb3-90c1-e70de6214c62" alt=""><figcaption></figcaption></figure>

<p align="center">Figure 7 RIGHT-RIGHT rotateLeft case</p>

The **balance** function for this RIGHT-RIGHT case is as follows:

```haskell
-- Example
-- RIGHT-RIGHT case - Left Rotation and re-colouring
--
--    g(Black)          p(Black)
--   / \               / \
--  gL p(Red) ==>    g(R) x
--     /  \           / \
--    pL  x(R)       gL  pL
--
-- The balance function performs direct transform
-- Different from AVLTrees, no rotation function is needed
balance (Node Black 
              gLeft 
              gValue 
              (Node Red pLeft 
                        pValue 
                        (Node Red xLeft xValue xRight))) =
         Node Black (Node Red gLeft gValue pLeft) 
                    pValue 
                    (Node Red xLeft xValue xRight)
```

\
**You are expected to implement other three cases for balance function**

**The LEFT-LEFT case (6%)**

**The LEFT-RIGHT case (7%)**

**The RIGHT-LEFT case (7%)**

**Note:** There is no need to implement explicit rotateLeft or rotateRight functions. Simply map the input subtree directly to the output subtree, as demonstrated in the **RIGHT-RIGHT** case.

You must place the definitions for all eight cases of **balance** together in one section, without inserting any other code between them; otherwise, this may result in a compile-time error.

<figure><img src="https://4176134073-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fh7TaE95oHiqyyd6yRfoJ%2Fuploads%2FXBQobMHGjIffnShKxllU%2FRBTree_Rotations.png?alt=media&amp;token=ca71bb24-5978-4823-a56c-a071219120a6" alt=""><figcaption></figcaption></figure>

<p align="center">Figure 8 All four rotation cases</p>

**Hints:** (??? represents your work)

You can use the following code as a starting point.

```haskell
-- LEFT-LEFT case - Right Rotation and re-colouring
--
--        g(Black)       p(Black)
--       / \            / \
--     p(R) gR  ==>    x   g(Red)
--     /  \                / \
--   x(R)  pR            pR  gR
--
-- The balance function performs direct transform
-- Different from AVLTrees, no rotation function is needed
balance (Node Black 
              (Node Red 
                    (Node Red xLeft xValue xRight) 
                    pValue
                    pRight) 
              gValue
              gRight ) = ???
 
-- LEFT-Right case - Left-Right Rotation and re-colouring
--
--        g(Black)       x(Black)
--       / \            /  \
--     p(R) gR  ==>   p(R)  g(Red)
--     / \            / \   / \
--    pL  x(R)       pL xL xR  gR
--
-- The balance function performs direct transform
-- Different from AVLTrees, no rotation function is needed
balance (Node Black 
              (Node Red 
                    pLeft
                    pValue 
                    (Node Red xLeft xValue xRight) )
              gValue
              gRight) = ???
 
-- RIGHT-LEFT case - Right-Left Rotation and re-colouring
--
--    g(Black)          x(Black)
--   /  \              /   \
--  gL p(Red) ==>    g(R)  p(Red)
--     /  \          / \   / \
--   x(R)  pR       gL xL xR pR
--
-- The balance function performs direct transform
-- Different from AVLTrees, no rotation function is needed
 
balance (Node Black 
              gLeft 
              gValue 
              (Node Red 
                    (Node Red xLeft xValue xRight) 
                    pValue
                    pRight)) = ???
 
```

**The default case - no violations and operations are needed**

Finally, don't forget to add the default case where no violations happens.

Ensure that it is placed immediately after all eight cases to achieve correct pattern matching.

```
-- Default: no violation
balance tree = tree 
```

**Testing your balance function**

You can use the following code to test your **balance** function:

```haskell
-- Left Left
--    10(B)
--   /
--   5(R)
--  /
-- 1(R)
--
-- Expected Output
-- Node Black (Node Red Empty 1 Empty) 5 (Node Red Empty 10 Empty)
 
t_leftleft = 
  Node Black
       (Node Red 
             (Node Red Empty 1 Empty) 
             5 
             Empty)
       10
       Empty
 
-- Left Right
--    10(B)
--   /
--  1(R)
--    \
--     5(R)
--
-- Expected Output
-- Node Black (Node Red Empty 1 Empty) 5 (Node Red Empty 10 Empty)
 
t_leftright = 
  Node Black
       (Node Red 
             Empty 
             1 
             (Node Red Empty 5 Empty))
       10
       Empty
 
 
-- Right Left 
--    1(B)
--     \
--     10(R)
--     / 
--    5(R)
--
-- Expected Output
-- Node Black (Node Red Empty 1 Empty) 5 (Node Red Empty 10 Empty)
 
 
t_rightleft = 
  Node Black
       Empty
       1
       (Node Red
             (Node Red Empty 5 Empty) 
             10
             Empty)
 
 
-- Right Right
--    1(B)
--     \
--     5(R)
--       \
--       10(R)
--
-- Expected Output
-- Node Black (Node Red Empty 1 Empty) 5 (Node Red Empty 10 Empty)
 
t_rightright = 
  Node Black
       Empty
       1
       (Node Red 
             Empty 
             5 
             (Node Red Empty 10 Empty))
 
main :: IO()
main = do
    print(balance t_leftleft)
    print(balance t_leftright)
    print(balance t_rightleft)
    print(balance t_rightright) 
```

**Expected output:**

The expected ouput should the same for all the above four cases:

```
Node Black (Node Red Empty 1 Empty) 5 (Node Red Empty 10 Empty)
Node Black (Node Red Empty 1 Empty) 5 (Node Red Empty 10 Empty)
Node Black (Node Red Empty 1 Empty) 5 (Node Red Empty 10 Empty)
Node Black (Node Red Empty 1 Empty) 5 (Node Red Empty 10 Empty)
```

#### **Task 4/6: Node Insertion (20%)**

The Red–Black tree will now be constructed by iteratively inserting elements into the tree with the **insertIntoTree** function.

```
insertIntoTree :: Ord a => a -> RBTree a -> RBTree a
insertIntoTree x tree = makeRootBlack(insert x tree)
```

For **insertIntoTree** to function correctly, the **makeRootBlack** and **insert** functions must be implemented.

**Task 4.1 Write function makeRootBlack to set the colour of a node (the root of the tree) to Black (5%)**

We need the **makeRootBlack** function because Red-Black trees requires that the root of a Red-Black tree is always Black.

**Hints:** (??? represents your work)

```haskell
makeRootBlack :: Ord a => RBTree a -> RBTree a 
makeRootBlack (Node _ left value right) = ???
```

**Task 4.2 Function insert (15%)**

The **insert** function handles the insertion of an element into the Red–Black tree, maintaining BST properties and using the **balance** function to fix any violations.

**Hints:** (??? represents your work)

1. **insert** has the same function signature as **insertIntoTree**.
2. An initial node is always **RED**.
3. Insertion follows the same rules as a Binary Search Tree.
4. Violations are fixed by calling the **balance** function.

```haskell
insert :: ???
insert x Empty = ???
insert x (Node colour left value right)
  | x < value     = balance (Node colour (insert x left) value right)
  | x > value     = ???
  | otherwise = Node colour left value right
```

**Test Input:**

```haskell
t0 = Empty
t1 = insertIntoTree 8 t0
t2 = insertIntoTree 24 t1
t3 = insertIntoTree 5 t2
t4 = insertIntoTree 10 t3
t5 = insertIntoTree 15 t4
t6 = insertIntoTree 18 t5
 
main :: IO()
main = do
    print (t4)
    print (t5)
    print (t6)
```

**Test Ouput:**

```
Node Black (Node Black Empty 5 Empty) 8 (Node Black (Node Red Empty 10 Empty) 24 Empty)
Node Black (Node Black Empty 5 Empty) 8 (Node Black (Node Red Empty 10 Empty) 15 (Node Red Empty 24 Empty))
Node Black (Node Black Empty 5 Empty) 8 (Node Red (Node Black Empty 10 Empty) 15 (Node Black (Node Red Empty 18 Empty) 24 Empty))
```

You can refer to Figure 6 for graphical representation of the trees.

**Create an RBTree from a List with createRBTreeFromList**

You can use **createRBTreeFromList**, which calls **insertIntoTree** to add the elements of a list to the tree.

Note that **createRBTreeFromList** adds elements in **right-to-left order**, which you need to take into account.

```haskell
createRBTreeFromList :: (Ord a) => [a] -> RBTree a
createRBTreeFromList = foldr insertIntoTree Empty
```

Using createBRTreeFromList with the following example data

```haskell
-- Insertion of elements into the RBTree in right-to-left order
t = createRBTreeFromList [18, 15, 10, 5, 24, 8]
 
main :: IO()
main = do
    print t
```

The output is the same as "print t6" in the previous example:

```
Node Black (Node Black Empty 5 Empty) 8 (Node Red (Node Black Empty 10 Empty) 15 (Node Black (Node Red Empty 18 Empty) 24 Empty))
```

This tree corresponds to the final tree in Figure 6 and is also shown in Figure 9.

<figure><img src="https://4176134073-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fh7TaE95oHiqyyd6yRfoJ%2Fuploads%2FPwAY3tSSTApXzvIblkHs%2Fexample_tree.png?alt=media&amp;token=ffdf6f13-0f54-4c27-a8dd-a1983cf71fcd" alt="" width="342"><figcaption></figcaption></figure>

<p align="center">Figure 9 The generated RBTree by adding 8, 24, 5, 10, 15, 18</p>

#### **Task 5/6: Pre-order Traversal (10%)**

**Task:**

* Implement a **pre-order** traversal function to output your tree your next multiple choice question.
* Return a **list of elements** in the tree in pre-order (i.e., root, left subtree, right subtree).
* You don't need to include the colour in the output.

**Hints:** (??? represents your work)

* **Recursively traverse root, left subtree, right subtree.**
* Ignore colours.
* You can also use **in-order** traversal (left subtree, root, right subtree) to verify that the elements in your tree are correctly ordered.

```haskell
preOrder :: RBTree a -> [a]
preOrder Empty = []
preOrder (Node colour left value right) = ???
```

**Example Input:**

```haskell
-- Insertion of elements into the RBTree in right-to-left order
t = createRBTreeFromList [18, 15, 10, 5, 24, 8]
 
main :: IO()
main = do
    print (preOrder t)
```

**Example Output:**

```
[8,5,15,10,24,18]
```

#### Task 6/6 An RBTree Construction Diagram (25%)

Select six distinct numbers in sequence from the first 100 digits of Pi:

```
3.141592653 5897932384 6264338327 9502884197 1693993751 
 0582097494 4592307816 4062862089 9862803482 5342117067
```

Highlight the digits you are using in your document or diagram.

Draw diagrams to illustrate the process of constructing a Red Black Tree with those numbers.  You need to **show the colour flipping or rotations** during construction as shown in Figure 6.

You can use any online or offline tools you like, such as Figma, Miro.com, Draw\.io, Visual Paradigm online, or MS Word, Visio, LibreOffice Draw. &#x20;

However, **text-based diagrams are not accepted and will be marked as zero**.

**Hand-drawn diagrams** may save time during drafting; however, they are **not accepted** for this submission, as the instructor is unable to authenticate handwriting.

You may be asked to demonstrate your diagram drawing during the interview.

### **Postscript: Comparing AVLTrees and Red-Black Trees**

This section is not required for completing your labwork.

Both **AVL Trees** and **Red–Black Trees** are types of **self-balancing binary search trees.**

* Both are **binary search trees**:
* left subtree contains smaller values, right subtree contains larger values.
* Both guarantee **O(log n)** time for:
* Search, Insertion, Deletion

Both Red black trees and AVL Trees use the **same types of rotations** to restore balance after insertions and deletions.

* **LEFT-LEFT (Right rotation)**
* **LEFT-RIGHT (Left–Right double rotation)**
* **RIGHT-LEFT(Right–Left double rotation)**
* **RIGHT-RIGHT (Left rotation)**

**The advantages of Red–Black trees include the following:**

1. **Red–Black trees use more flexible balancing rules**, whereas AVL trees enforce stricter balance by restricting the balance factor to the range −1 to 1, which usually results in more rotations.
2. **Red–Black trees are more memory efficient**, as they require only one extra bit to represent the node colour, while AVL trees need an additional field to store the height of each node.

While **AVLTrees** are used mainly for teaching, **Red–Black Trees are widely used in practice** to implement efficient ordered data structures. They underpin **maps and sets in standard libraries** (such as C++ **std::map** and Java **TreeMap**), and are used in **operating systems** for tasks like memory management and process scheduling. They are also employed in **database systems** such as PostgreSQL, MySQL, and SQLite, particularly in **in-memory components** like query planners and metadata management. In addition, Red–Black Trees are used in **compilers** to implement symbol tables and in **file systems** to manage metadata efficiently, where predictable **O(log n)** performance is essential.