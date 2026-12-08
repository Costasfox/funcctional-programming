# M1-M3

### **M1 Book**

**Objective:** Practise record syntax and accessing data fields.

#### 1. Define the Book record

Define a `Book` data type with the following data fields:

{% code expandable="true" %}

```
title :: String
author :: String
pages :: Int
```

{% endcode %}

deriving from Show and Eq

#### 2. functions

Write the following functions:

```
getTitle :: Book -> String
```

Return the title of a book.

```
isLongBook :: Book -> Bool
```

Return `True` if the book has more than 300 pages.

```
countLongBooks :: [Book] -> Int
```

Count how many books have more than 300 pages.

#### **Test cases:**

```hs
main :: IO ()
main = do
    let book1 = Book "Haskell Basics" "Alice" 250
    let book2 = Book "Functional Programming" "Bob" 400
    let book3 = Book "Programming Concepts" "Charlie" 350

    print $ getTitle book1 -- "Haskell Basics"

    print $ isLongBook book1 -- False

    print $ isLongBook book2 -- True

    print $ countLongBooks [book1, book2, book3] -- 2
```

### M2 User Database Management

#### 1. the User Data Type

Define a `User` data type to represent a database record containing a user ID and username.

```haskell
uId :: Int
name :: String
```

You also need to derive the data type from **Show** and **Eq**.&#x20;

#### **2. Look up a user safely**

Write a function:

```haskell
lookupUser :: Int -> [User] -> Maybe String
```

The function should search the list of users using the given ID and return `Just username` if a matching user is found, or `Nothing` otherwise.

#### Hint

Use list recursion with pattern matching, or use Data.List(find)

#### Test Your Functions

Use the following sample data:

```haskell
users :: [User]
users =
    [ User 101 "Alice",
      User 102 "Bob",
      User 103 "Charlie"
    ]
```

#### **Test Cases**

| Test                          | Function call          | Expected result  |
| ----------------------------- | ---------------------- | ---------------- |
| Existing user (first record)  | `lookupUser 101 users` | `Just "Alice"`   |
| Existing user (middle record) | `lookupUser 102 users` | `Just "Bob"`     |
| Existing user (last record)   | `lookupUser 103 users` | `Just "Charlie"` |
| Non-existing user             | `lookupUser 104 users` | `Nothing`        |
| Empty database                | `lookupUser 101 []`    | `Nothing`        |

{% code expandable="true" %}

```haskell
main :: IO()
main = do
    print $ lookupUser 101 users -- Just "Alice"
    print $ lookupUser 102 users -- Just "Bob"
    print $ lookupUser 103 users -- Just "Charlie"
    print $ lookupUser 104 users -- Nothing
    print $ lookupUser 101 [] -- Nothing
```

{% endcode %}

### M3 Multi-Factor User Account Verification

#### Objective:

Practice designing Algebraic Data Types (ADTs) with richer record fields and using `Either` to handle multi-stage validation checks (such as verifying usernames alongside secondary authentication tokens and PINs).

#### Starter Code Template

{% code expandable="true" %}

```haskell
data VerificationMethod =  -- [TODO] Task 1

data VerificationStatus = Unverified | Pending | Verified deriving (Show, Eq)

data UserAccount = UserAccount
  { uId   :: Int,
    method   :: VerificationMethod,
    status   :: VerificationStatus,
    name :: String
  } deriving (Show, Eq)
  
methodInfo :: VerificationMethod ->String
-- [TODO] Task 2

verifyAccount :: UserAccount -> Either String String
-- [TODO] Task 3

```

{% endcode %}

#### M3.1: Define `VerificationMethod` (Sum Type with Record Fields)

Create a type named `VerificationMethod` that derives `Show` and `Eq`, with three constructors:

* `EmailCheck` with a named field `email :: String`
* `SmsCheck` with named fields `phoneNumber :: String` and `pin :: String`
* `AppCheck` with named fields `appName :: String` and `token :: String`

deriving from Show and Eq

#### M3.2: methodInfo

```
methodInfo :: VerificationMethod -> String
```

Use pattern matching directly in the function arguments to handle each constructor and return the corresponding formatted string:

* `EmailCheck`: Return `"email <email>"`
* `SmsCheck`: Return `"SMS PIN <pin> from <phoneNumber>"`
* `AppCheck`: Return `"token <token> from App <appName>"`

{% hint style="info" %}
Important Syntax Note: Because constructors with fields require grouping when pattern-matching in function heads, make sure to wrap each constructor pattern in parentheses (e.g., methodInfo `(EmailCheck e) = ...`).
{% endhint %}

#### M3.3 verifyAccount

Implement a function with the following signature:

```
verifyAccount :: UserAccount -> Either String String
```

1. Pattern Match the Record: Destructure the `UserAccount` constructor directly in the function arguments using position-based record matching: `(UserAccount id method status name)`.
2. Validate with Guards (`|`):

   * If the username is empty (`null name`), return `Left "Error: Username cannot be empty"`.
   * Otherwise (`otherwise`), return `Right` containing a formatted message: `"Verifying user <userId> via <methodInfo method>"`.

#### Hint

You can refer to order.hs on lecture slide 23 and 24. However, this exercise is easier than order.hs.

#### Test Code

```haskell
main :: IO ()
main = do
    print $ methodInfo (EmailCheck "test@example.com")
    print $ methodInfo (SmsCheck "555-1234" "9876")

    let uInvalid = UserAccount 
          { uId = 2,
            method = AppCheck { appName = "app_auth_99", token = "ABCD" }, -- Empty token triggers Left
            status = Unverified,
            name = ""
          }

    let u1 = UserAccount 
          { uId = 1,
            method = SmsCheck { phoneNumber = "07512345678", pin = "1234" },
            status = Pending,
            name = "alice_dev"
          }
    
    let u2 = UserAccount 
          { uId = 2,
            method = AppCheck { appName = "app_auth_99", token = "ABCD" }, -- Empty token triggers Left
            status = Unverified,
            name = "bob_coder"
          }

    print $ verifyAccount uInvalid
    print $ verifyAccount u1
    print $ verifyAccount u2
```

#### Expected Output

{% code expandable="true" %}

```hs
"email email test@example.com"
"SMS PIN 9876 from 555-1234"
Left "Error: Username cannot be empty"
Right "Verifying user 1 via SMS PIN 1234 from 07512345678"
Right "Verifying user 2 via token ABCD from App app_auth_99"
```

{% endcode %}