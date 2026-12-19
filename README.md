# Dart Practice Projects

A collection of practical Dart tasks designed to strengthen programming fundamentals through real-world problem-solving scenarios.

This project focuses on understanding how Dart concepts work together to solve problems, rather than practicing syntax through isolated examples.

## About The Project

This repository contains six practical tasks covering important Dart fundamentals:

- Variables and Data Types
- Conditions (`if`, `else`, `switch`)
- Loops (`for`, `while`)
- Collections (`List`, `Map`)
- Functions and Return Values
- Basic Problem Solving
- Data Analysis and Processing

Each task represents a small programming problem inspired by situations that developers may encounter when building real applications.

## Project Structure

```text
dart-practice-projects/
│
├── lib/
│   └── main.dart
│
├── README.md
└── .gitignore
```

### Why Is Everything Inside One File?

For this learning stage, all tasks and their functions are written inside a single `main.dart` file.

I intentionally decided not to separate the code into multiple external Dart files or use classes yet.

The reason is that I am still strengthening my Dart fundamentals and have not started learning Object-Oriented Programming (OOP).

After learning OOP and understanding how to organize larger projects, I plan to improve the project structure and separate responsibilities into different files and classes.

This is a temporary learning decision, not a recommended structure for large production applications.

## Tasks Overview

### Task 1: Number List Analyzer

**Objective:**

Analyze a list of 10 integers and extract useful information.

**Requirements:**

1. Print all even numbers.
2. Print all odd numbers.
3. Find the largest and smallest numbers.
4. Calculate the sum and average.
5. Count numbers greater than 50.

**Concepts Used:**

- `List<int>`
- `for` loops
- `if` conditions
- Modulo operator `%`
- Variables and counters
- Functions
- `return`

**Sample Output:**

```text
Even Numbers: [12, 8, 90, 72, 6, 100]
Odd Numbers: [55, 33, 41, 25]
Largest: 100
Smallest: 6
Sum: 442
Average: 44.2
Greater than 50: 4
```

**Important Notes:**

- The largest and smallest values are initialized using the first list element.
- The sum is calculated by accumulating each number.
- The average is calculated using the sum divided by the list length.
- The program assumes the list is not empty when finding the largest and smallest numbers.

---

### Task 2: Product Price Manager

**Objective:**

Manage product names and prices using a Map.

**Sample Data:**

```dart
Map<String, double> products = {
  'Laptop': 25000,
  'Mouse': 150,
  'Keyboard': 350,
  'Monitor': 4500,
  'Headphones': 800,
};
```

**Requirements:**

1. Print all products and prices.
2. Find the most expensive product.
3. Find the cheapest product.
4. Calculate the total price of all products.
5. Print products with prices greater than 100.

**Concepts Used:**

- `Map<String, double>`
- Map entries and values
- `for` loops
- Conditions
- Comparison operators
- Accumulation
- Functions

**Sample Output:**

```text
Laptop: 25000.0
Mouse: 150.0
Keyboard: 350.0
Monitor: 4500.0
Headphones: 800.0

Most Expensive: Laptop
Cheapest: Mouse
Total Price: 30800.0

Products above 100:
Laptop: 25000.0
Mouse: 150.0
Keyboard: 350.0
Monitor: 4500.0
Headphones: 800.0
```

**Important Notes:**

- A Map stores products as keys and their prices as values.
- `entries` allows access to both the product name and its price.
- The program compares prices to find the most expensive and cheapest products.
- All five products currently have prices greater than 100.
- The current implementation assumes the Map contains at least one product.

---

### Task 3: Functions Practice

**Objective:**

Practice dividing a problem into separate reusable functions.

**Sample Data:**

```dart
List<int> numbers = [10, 25, 40, 15, 60, 8, 90];
```

**Requirements:**

1. Calculate the sum.
2. Calculate the average.
3. Return the largest number.
4. Count even numbers.
5. Return a new List containing numbers greater than 20.

**Concepts Used:**

- Function declaration
- Parameters
- Return types
- `return`
- Lists
- Loops
- Conditions
- Reusable functions

**Functions Implemented:**

| Function | Responsibility |
|---|---|
| `calculateSum()` | Calculates the total |
| `calculateAverage()` | Calculates the average |
| `findLargestNumber()` | Returns the largest number |
| `countEvenNumbers()` | Counts even numbers |
| `getNumbersAbove20()` | Returns a filtered List |

**Sample Output:**

```text
Sum: 248
Average: 35.42857142857143
Largest: 90
Even Count: 4
Numbers above 20: [25, 40, 60, 90]
```

**Important Notes:**

- Each function has one clear responsibility.
- Functions receive data through parameters.
- Functions return results instead of printing everything directly.
- `calculateAverage()` handles an empty List by returning 0.
- This task reinforces the importance of reusable code.

---

### Task 4: Word Counter

**Objective:**

Analyze a list of words and count how many times each word appears.

**Sample Data:**

```dart
List<String> words = [
  'Flutter',
  'Dart',
  'Flutter',
  'Java',
  'Dart',
  'Flutter',
  'Python',
  'Java',
  'Dart',
];
```

**Requirements:**

1. Count how many times each word appears.
2. Print each unique word.
3. Find the most repeated word.
4. Count the total number of unique words.

**Concepts Used:**

- `List<String>`
- `Map<String, int>`
- `containsKey()`
- Map updates
- Loops
- Conditions
- Functions

**Sample Output:**

```text
Word Counts:
Flutter: 3
Dart: 3
Java: 2
Python: 1

Unique Words: [Flutter, Dart, Java, Python]
Most Repeated: Flutter
Total Unique Words: 4
```

**Important Notes:**

- A Map is used to store each unique word and its occurrence count.
- `containsKey()` checks whether a word already exists.
- If the word exists, its counter increases by one.
- Otherwise, a new entry is created with an initial count of 1.
- The Map automatically keeps only one entry per unique key.
- If multiple words have the same highest count, the current implementation returns the first one encountered.

---

### Task 5: Student Grades

**Objective:**

Manage student information and analyze their grades.

**Sample Data:**

```dart
List<Map<String, dynamic>> students = [
  {'name': 'Ahmed', 'grade': 85},
  {'name': 'Mohamed', 'grade': 45},
  {'name': 'Ali', 'grade': 70},
  {'name': 'Omar', 'grade': 30},
  {'name': 'Youssef', 'grade': 95},
];
```

**Requirements:**

1. Print all students and their grades.
2. Find students who passed (grade 50 or above).
3. Find students who failed.
4. Calculate the class average.
5. Find the student with the highest grade.

**Concepts Used:**

- Nested data structures
- `List<Map<String, dynamic>>`
- Map access
- Conditions
- Loops
- Functions
- Boolean parameters
- Nullable return values

**Sample Output:**

```text
Ahmed: 85
Mohamed: 45
Ali: 70
Omar: 30
Youssef: 95

Passed Students:
Ahmed
Ali
Youssef

Failed Students:
Mohamed
Omar

Class Average: 65.0
Highest Student: {name: Youssef, grade: 95}
```

**Important Notes:**

- Each student is represented by a Map containing a name and a grade.
- A List stores all student records.
- The passing condition is `grade >= 50`.
- The class average is calculated from all student grades.
- `findHighestGradeStudent()` returns a nullable Map because the student List could be empty.
- `dynamic` is used because the Map contains values of different types.
- In future OOP practice, student data can be represented using a dedicated `Student` class instead.

---

### Task 6: Shopping Cart

**Objective:**

Simulate a basic shopping cart and calculate the final price after applying a discount.

**Sample Data:**

```dart
Map<String, double> products = {
  'Laptop': 25000,
  'Mouse': 150,
  'Keyboard': 350,
  'Headphones': 800,
  'Monitor': 4500,
};

List<String> cart = [
  'Mouse',
  'Keyboard',
  'Headphones',
];
```

**Requirements:**

1. Display all products in the cart with their prices.
2. Calculate the total price.
3. Apply a 10% discount if the total exceeds 1000.
4. Find the most expensive product in the cart.
5. Write a function that returns the final price after discount.

**Concepts Used:**

- `Map<String, double>`
- `List<String>`
- Loops
- Conditions
- `containsKey()`
- `continue`
- Functions
- Return values
- Basic calculations

**Sample Output:**

```text
Mouse: 150.0
Keyboard: 350.0
Headphones: 800.0

Total: 1300.0
Most Expensive: Headphones
Final Price: 1170.0
```

**Important Notes:**

- The product Map stores the available products and their prices.
- The cart List stores the selected product names.
- The program searches for each cart product in the product Map.
- `containsKey()` checks whether the product exists.
- `continue` skips unavailable products.
- The discount is applied only when the total is greater than 1000.
- The discount is calculated as 10% of the total.
- The final price is returned by a separate function.

---

## Shared Functions

Some functions are reused between tasks to avoid unnecessary code duplication.

| Function | Used In |
|---|---|
| `calculateSum()` | Task 1, Task 3 |
| `calculateAverage()` | Task 1, Task 3 |
| `findLargestNumber()` | Task 1, Task 3 |

This helps demonstrate how a function can be reused in different parts of a program.

## General Development Notes

### Code Organization

The project currently uses a single Dart file because I have not started OOP yet.

The goal is to understand functions, parameters, return values, collections, and problem-solving before introducing classes and more advanced project structures.

### Problem-Solving Approach

For each task, the main steps are:

1. Understand the requirements.
2. Identify the input and expected output.
3. Choose suitable data structures.
4. Break the problem into smaller operations.
5. Implement the solution using functions.
6. Test the results.
7. Review the code and identify possible improvements.

### Edge Cases To Improve

The current solutions focus on the main requirements. Some additional cases should be tested and handled:

- Empty Lists and empty Maps.
- Negative numbers and duplicate values.
- Products with missing prices.
- Empty shopping carts.
- Multiple words with the same highest frequency.
- Invalid student grades.
- Products with zero or negative prices.

These cases are important because a program should not only work with the sample data but should also handle unexpected input safely.

## Learning Goals

The main goal of this repository is not simply to complete six tasks.

It is to develop the ability to:

- Understand programming problems.
- Select appropriate data structures.
- Use loops and conditions in practical situations.
- Write reusable functions.
- Analyze and process data.
- Debug errors and understand their root causes.
- Improve code readability and organization.
- Prepare for Object-Oriented Programming (OOP).

## Future Improvements

After completing the Dart fundamentals and learning OOP, I plan to:

- Introduce Classes and Objects.
- Replace `dynamic` where stronger types are appropriate.
- Separate tasks into multiple Dart files.
- Improve input validation and error handling.
- Add more test cases.
- Refactor repeated logic.
- Apply better software design principles.

## Final Note

This repository represents part of my journey toward becoming a Software Engineer and specializing in Flutter Development.

I am focusing on understanding the logic behind the code, learning how to solve problems independently, and building a strong foundation before moving to more advanced concepts.

**Learning to build software, not just write code.**
