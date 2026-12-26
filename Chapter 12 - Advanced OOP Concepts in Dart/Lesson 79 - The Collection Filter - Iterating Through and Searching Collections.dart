// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 12 — Advanced OOP Concepts in Dart
// Lesson:  Lesson 79: The Collection Filter: Iterating Through and Searching Collections
// Run:     dart run "Chapter 12 - Advanced OOP Concepts in Dart/Lesson 79 - The Collection Filter - Iterating Through and Searching Collections.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Health Boost Pipeline
// ----------------------------------------------------------------------------
class Hero {
  String name;
  int health = 50;
  Hero(this.name);

  void heal() {
    health += 25;
    print('✨ $name was healed! Health is now $health.');
  }
}

void example1_recognizeTheHealthBoost() {
  // Create a list of heroes
  List<Hero> party = [
    Hero('Knight'),
    Hero('Medic'),
    Hero('Archer')
  ];
  print('=== HEALING PIPELINE START ===');

  // Visit every hero in the list
  for (Hero character in party) {
    character.heal();
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): 👀 Recognize: The Health Boost Pipeline
// ----------------------------------------------------------------------------
// for (Hero character in party) {

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Scoreboard
// ----------------------------------------------------------------------------
void example2_predictTheScoreboard() {
  // Player names are the keys, and scores are the values
  Map<String, int> highScores = {
    'Alex': 9500,
    'Sam': 12000,
    'Jordan': 8400
  };

  // Visit every entry in the Map
  highScores.forEach((playerName, score) {
    print('Player $playerName scored $score points.');
  });
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Scoreboard
// ----------------------------------------------------------------------------
// (playerName, score)

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Scoreboard
// ----------------------------------------------------------------------------
// for (String name in highScores.keys) {
//   print(name);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Scoreboard
// ----------------------------------------------------------------------------
// for (int score in highScores.values) {
//   print(score);
// }

// ----------------------------------------------------------------------------
// Example 3: Searching a List (`.where()` and `.firstWhere()`)
// ----------------------------------------------------------------------------
void example3_searchingAListWhere() {
  List<int> levels = [5, 12, 8, 20, 3, 15];

  // Find all levels greater than 10
  Iterable<int> hardLevels = levels.where((lvl) => lvl > 10);
  print(hardLevels); // Output: (12, 20, 15)

  // Find only the first level greater than 10
  int firstHard = levels.firstWhere((lvl) => lvl > 10);
  print(firstHard); // Output: 12
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Searching a List (`.where()` and `.firstWhere()`)
// ----------------------------------------------------------------------------
// (lvl) => lvl > 10

// ----------------------------------------------------------------------------
// Example 4: Searching a Map (`.containsKey()`)
// ----------------------------------------------------------------------------
void example4_searchingAMapContainskey() {
  Map<String, String> passwords = {
    'Admin': 'SuperSecret',
    'Guest': '12345'
  };

  // Check whether the Admin key exists
  if (passwords.containsKey('Admin')) {
    print('Admin folder found! Password is: ${passwords['Admin']}');
  } else {
    print('Folder not found.');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Product Catalog Filter
// ----------------------------------------------------------------------------
// class Product {
//   String name;
//   int price;
//   Product(this.name, this.price);
// }
//
// void main() {
//   print('=== INVENTORY CHECK ===');
//
//   List<Product> inventory = [
//     Product('Notebook', 10),
//     Product('Office Chair', 150),
//     Product('Water Bottle', 10),
//     Product('Laptop', 1000)
//   ];
//
//   // TODO 1: Use .where() to find all products with a price greater than 20.
//   // Store the result in a variable named 'expensiveProducts'.
//   print('Expensive Products:');
//
//   // TODO 2: Use a for-in loop to print the name of every expensive product.
//
//   print('\n=== STOCK VALUE CHECK ===');
//
//   Map<String, int> stockValues = {
//     'Main Store': 500,
//     'Warehouse': 1200,
//     'Display Room': 50
//   };
//
//   int totalValue = 0;
//
//   // TODO 3: Use .forEach() to add every stock value to 'totalValue'.
//   // Hint: stockValues.forEach((location, amount) { ... })
//
//   print('Total Stock Value: $totalValue');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// // 1. Filter the products
// Iterable<Product> expensiveProducts =
//     inventory.where((product) => product.price > 20);
//
// // 2. Loop through the expensive products
// for (Product item in expensiveProducts) {
//   print('- ${item.name}');
// }
//
// // 3. Add all the stock values
// stockValues.forEach((location, amount) {
//   totalValue += amount;
// });

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 1: Run it
// ----------------------------------------------------------------------------
// === INVENTORY CHECK ===
// Expensive Products:
// - Office Chair
// - Laptop
//
// === STOCK VALUE CHECK ===
// Total Stock Value: 1750

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// No stock information found for the Online Store!

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 79: The Collection Filter: Iterating Through and Searching Collections');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Health Boost Pipeline ---');
  example1_recognizeTheHealthBoost();

  print('\n--- Example 2: 🧠 Predict: The Scoreboard ---');
  example2_predictTheScoreboard();

  print('\n--- Example 3: Searching a List (`.where()` and `.firstWhere()`) ---');
  example3_searchingAListWhere();

  print('\n--- Example 4: Searching a Map (`.containsKey()`) ---');
  example4_searchingAMapContainskey();
}
