
void main() {
  print('========== TASK 1 ==========');
  runNumberAnalyzer();

  print('\n========== TASK 2 ==========');
  runProductManager();

  print('\n========== TASK 3 ==========');
  runFunctionsPractice();

  print('\n========== TASK 4 ==========');
  runWordCounter();

  print('\n========== TASK 5 ==========');
  runStudentGrades();

  print('\n========== TASK 6 ==========');
  runShoppingCart();
}

// ==========================================
// TASK 1: NUMBER LIST ANALYZER
// ==========================================

void runNumberAnalyzer() {
  List<int> numbers = [12, 55, 8, 90, 33, 72, 41, 6, 100, 25];

  print('Even Numbers: ${getEvenNumbers(numbers)}');
  print('Odd Numbers: ${getOddNumbers(numbers)}');
  print('Largest: ${findLargestNumber(numbers)}');
  print('Smallest: ${findSmallestNumber(numbers)}');
  print('Sum: ${calculateSum(numbers)}');
  print('Average: ${calculateAverage(numbers)}');
  print('Greater than 50: ${countGreaterThan50(numbers)}');
}

List<int> getEvenNumbers(List<int> numbers) {
  List<int> result = [];

  for (int number in numbers) {
    if (number % 2 == 0) {
      result.add(number);
    }
  }

  return result;
}

List<int> getOddNumbers(List<int> numbers) {
  List<int> result = [];

  for (int number in numbers) {
    if (number % 2 != 0) {
      result.add(number);
    }
  }

  return result;
}

int findLargestNumber(List<int> numbers) {
  int largest = numbers.first;

  for (int number in numbers) {
    if (number > largest) {
      largest = number;
    }
  }

  return largest;
}

int findSmallestNumber(List<int> numbers) {
  int smallest = numbers.first;

  for (int number in numbers) {
    if (number < smallest) {
      smallest = number;
    }
  }

  return smallest;
}

int calculateSum(List<int> numbers) {
  int sum = 0;

  for (int number in numbers) {
    sum += number;
  }

  return sum;
}

double calculateAverage(List<int> numbers) {
  if (numbers.isEmpty) return 0;

  return calculateSum(numbers) / numbers.length;
}

int countGreaterThan50(List<int> numbers) {
  int count = 0;

  for (int number in numbers) {
    if (number > 50) {
      count++;
    }
  }

  return count;
}

// ==========================================
// TASK 2: PRODUCT PRICE MANAGER
// ==========================================

void runProductManager() {
  Map<String, double> products = {
    'Laptop': 25000,
    'Mouse': 150,
    'Keyboard': 350,
    'Monitor': 4500,
    'Headphones': 800,
  };

  printProducts(products);
  print('Most Expensive: ${findMostExpensiveProduct(products)}');
  print('Cheapest: ${findCheapestProduct(products)}');
  print('Total Price: ${calculateProductsTotal(products)}');

  print('Products above 100:');
  printProductsAbove100(products);
}

void printProducts(Map<String, double> products) {
  for (var product in products.entries) {
    print('${product.key}: ${product.value}');
  }
}

String findMostExpensiveProduct(Map<String, double> products) {
  String result = products.keys.first;
  double highestPrice = products.values.first;

  for (var product in products.entries) {
    if (product.value > highestPrice) {
      highestPrice = product.value;
      result = product.key;
    }
  }

  return result;
}

String findCheapestProduct(Map<String, double> products) {
  String result = products.keys.first;
  double lowestPrice = products.values.first;

  for (var product in products.entries) {
    if (product.value < lowestPrice) {
      lowestPrice = product.value;
      result = product.key;
    }
  }

  return result;
}

double calculateProductsTotal(Map<String, double> products) {
  double total = 0;

  for (double price in products.values) {
    total += price;
  }

  return total;
}

void printProductsAbove100(Map<String, double> products) {
  for (var product in products.entries) {
    if (product.value > 100) {
      print('${product.key}: ${product.value}');
    }
  }
}

// ==========================================
// TASK 3: FUNCTIONS PRACTICE
// ==========================================

void runFunctionsPractice() {
  List<int> numbers = [10, 25, 40, 15, 60, 8, 90];

  print('Sum: ${calculateSum(numbers)}');
  print('Average: ${calculateAverage(numbers)}');
  print('Largest: ${findLargestNumber(numbers)}');
  print('Even Count: ${countEvenNumbers(numbers)}');
  print('Numbers above 20: ${getNumbersAbove20(numbers)}');
}

int countEvenNumbers(List<int> numbers) {
  int count = 0;

  for (int number in numbers) {
    if (number % 2 == 0) {
      count++;
    }
  }

  return count;
}

List<int> getNumbersAbove20(List<int> numbers) {
  List<int> result = [];

  for (int number in numbers) {
    if (number > 20) {
      result.add(number);
    }
  }

  return result;
}

// ==========================================
// TASK 4: WORD COUNTER
// ==========================================

void runWordCounter() {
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

  Map<String, int> wordCounts = countWords(words);

  print('Word Counts:');
  printWordCounts(wordCounts);

  print('Unique Words: ${wordCounts.keys.toList()}');
  print('Most Repeated: ${findMostRepeatedWord(wordCounts)}');
  print('Total Unique Words: ${wordCounts.length}');
}

Map<String, int> countWords(List<String> words) {
  Map<String, int> wordCounts = {};

  for (String word in words) {
    if (wordCounts.containsKey(word)) {
      wordCounts[word] = wordCounts[word]! + 1;
    } else {
      wordCounts[word] = 1;
    }
  }

  return wordCounts;
}

void printWordCounts(Map<String, int> wordCounts) {
  for (var entry in wordCounts.entries) {
    print('${entry.key}: ${entry.value}');
  }
}

String findMostRepeatedWord(Map<String, int> wordCounts) {
  String result = '';
  int highestCount = 0;

  for (var entry in wordCounts.entries) {
    if (entry.value > highestCount) {
      highestCount = entry.value;
      result = entry.key;
    }
  }

  return result;
}

// ==========================================
// TASK 5: STUDENT GRADES
// ==========================================

void runStudentGrades() {
  List<Map<String, dynamic>> students = [
    {'name': 'Ahmed', 'grade': 85},
    {'name': 'Mohamed', 'grade': 45},
    {'name': 'Ali', 'grade': 70},
    {'name': 'Omar', 'grade': 30},
    {'name': 'Youssef', 'grade': 95},
  ];

  printStudents(students);

  print('Passed Students:');
  printStudentsByResult(students, true);

  print('Failed Students:');
  printStudentsByResult(students, false);

  print('Class Average: ${calculateClassAverage(students)}');

  Map<String, dynamic>? highestStudent =
      findHighestGradeStudent(students);

  print('Highest Student: $highestStudent');
}

void printStudents(List<Map<String, dynamic>> students) {
  for (var student in students) {
    print('${student['name']}: ${student['grade']}');
  }
}

void printStudentsByResult(
  List<Map<String, dynamic>> students,
  bool passed,
) {
  for (var student in students) {
    int grade = student['grade'];

    if (passed && grade >= 50) {
      print(student['name']);
    } else if (!passed && grade < 50) {
      print(student['name']);
    }
  }
}

double calculateClassAverage(List<Map<String, dynamic>> students) {
  if (students.isEmpty) return 0;

  int total = 0;

  for (var student in students) {
    total += student['grade'] as int;
  }

  return total / students.length;
}

Map<String, dynamic>? findHighestGradeStudent(
  List<Map<String, dynamic>> students,
) {
  if (students.isEmpty) return null;

  Map<String, dynamic> highestStudent = students.first;

  for (var student in students) {
    if (student['grade'] > highestStudent['grade']) {
      highestStudent = student;
    }
  }

  return highestStudent;
}

// ==========================================
// TASK 6: SHOPPING CART
// ==========================================

void runShoppingCart() {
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

  printShoppingCart(cart, products);

  double total = calculateCartTotal(cart, products);

  print('Total: $total');

  print('Most Expensive: ${findMostExpensiveInCart(cart, products)}');

  print('Final Price: ${calculateFinalPrice(total)}');
}

void printShoppingCart(
  List<String> cart,
  Map<String, double> products,
) {
  for (String product in cart) {
    if (products.containsKey(product)) {
      print('$product: ${products[product]}');
    } else {
      print('$product is not available');
    }
  }
}

double calculateCartTotal(
  List<String> cart,
  Map<String, double> products,
) {
  double total = 0;

  for (String product in cart) {
    if (products.containsKey(product)) {
      total += products[product]!;
    }
  }

  return total;
}

String findMostExpensiveInCart(
  List<String> cart,
  Map<String, double> products,
) {
  String result = '';
  double highestPrice = -1;

  for (String product in cart) {
    if (products.containsKey(product)) {
      double price = products[product]!;

      if (price > highestPrice) {
        highestPrice = price;
        result = product;
      }
    }
  }

  return result;
}

double calculateFinalPrice(double total) {
  if (total > 1000) {
    return total - (total * 0.10);
  }

  return total;
}
