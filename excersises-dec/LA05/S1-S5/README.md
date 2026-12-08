# S1-S5

### S1 Item

1. Define an Item data type **Item** in Haskell for a supermarket using a data record;&#x20;

The data structure should the following fields

{% code expandable="true" %}

```
name :: String
price:: Double
quantity :: Int
```

{% endcode %}

&#x20;deriving from Show and Eq

2. Define an item with following properties and print it

{% code expandable="true" %}

```
name = "banana"
price = 0.78
quantity = 100 
```

{% endcode %}

### S2 Safe Head

1. Write a function `safeHead`  using pattern matching that returns `Nothing` if the list is empty, and `Just x` if the list starts with `x`.

{% code expandable="true" %}

```haskell
safeHead :: [a] -> Maybe a
```

{% endcode %}

2. Write a function isHeadValid taking the return from safeHead and tell if the head exists

{% code expandable="true" %}

```hs
isHeadValid :: Maybe a -> Bool
```

{% endcode %}

#### Test Cases

{% code expandable="true" %}

```hs
main :: IO ()
main = do
    print $ safeHead ([] :: [Int]) -- Nothing
    print $ safeHead [1, 2, 3] -- Just 1
    print $ isHeadValid (safeHead ([] :: [Int])) -- False
    print $ isHeadValid (safeHead [1,2,3]) -- True
```

{% endcode %}

### S3 Traffic Light State Machine:

#### 1 Define TrafficLight

Define a sum type called `TrafficLight` with three constructors: `Red`, `Yellow`, and `Green`.

#### 2 nextLight

Write a function **nextLight** that transitions lights in the standard sequence (`Red -> Green -> Yellow -> Red`) with the following signature:

{% code expandable="true" %}

```haskell
nextLight :: TrafficLight -> TrafficLight
```

{% endcode %}

#### 3 shouldStop

Write a function shouldStop to tell a driver if the current traffic light display is Red with the following signature:

```haskell
shouldStop :: TrafficLight -> Bool
```

#### Test Cases

{% code expandable="true" %}

```haskell
main :: IO ()
main = do
    print $ nextLight Red       -- Green
    print $ nextLight Green     -- Yellow
    print $ nextLight Yellow    -- Red

    print $ shouldStop Red      -- True
    print $ shouldStop Green    -- False
    print $ shouldStop Yellow   -- False
```

{% endcode %}

#### Hint&#x20;

Use sum data types and deriving from **Show** and **Eq**

### **S4 Shape**

**Objective:** Practise pattern matching with multiple constructors and fields.

#### 1. Shape

Define a shape type which can be a Circle  or a Rectangle

The Circle is defined by a Double radius.

The Rectangle is defined by a Double width and a Double Height.

No field names are required.

You need to support **Show** and **Eq**.

#### 2. function area

Write a function:

```
area :: Shape -> Double
```

Calculate the area of a circle or rectangle ( **pi** can be directly used)&#x20;

**Test cases:**

```haskell
main :: IO()
main = do
    print $ area (Circle 2) -- 12.566370614359172
    print $ area (Rectangle 4 5) -- 20.0
    print $ area (Rectangle 3 3) -- 9.0
```

### **S5 Optional Phone Number**

**Objective:** Understand how ADTs can represent optional values.

Define a phone number type:

```haskell
data PhoneNumber
    = NoPhone
    | Phone String
    deriving (Show, Eq)
```

Write a function:

```haskell
getPhone :: PhoneNumber -> String
```

Return the phone number if available, or `"Not provided"` otherwise.

**Test cases:**

```hs
getPhone (Phone "07700123456") -- "07700123456"

getPhone NoPhone -- "Not provided"
```

#### Hints

Use pattern matching

Use ( ) for destructuring in pattern matching.