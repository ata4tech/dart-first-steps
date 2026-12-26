// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 44: The Ultimate Data Dictionary: Understanding Maps
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 44 - The Ultimate Data Dictionary - Understanding Maps.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Product Database
// ----------------------------------------------------------------------------
void example1_recognizeTheProductDatabase() {
  // 1. Define the types of Keys and Values
  Map<String, int> productPrices = {
    'Laptop': 850,
    'Keyboard': 45,
    'Monitor': 200
  };

  print('Product Database: $productPrices');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Safely Opening the Lockers
// ----------------------------------------------------------------------------
// heroPower['Batman']

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Language Dictionary
// ----------------------------------------------------------------------------
void example2_predictTheLanguageDictionary() {
  Map<String, String> dictionary = {
    'Library': 'A place where people read or borrow books',
    'Garden': 'A place where plants and flowers grow'
  };

  // Search for a word that isn't in the dictionary
  String? definition = dictionary['Museum'];
  print('Definition: $definition');
}

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: The Language Dictionary
// ----------------------------------------------------------------------------
void example3_predictTheLanguageDictionary() {
  Map<String, String> dictionary = {
    'Library': 'A place where people read or borrow books',
    'Garden': 'A place where plants and flowers grow'
  };

  // Use a backup message if the Key doesn't exist
  String definition =
      dictionary['Museum'] ?? 'Word not found in dictionary.';
  print('Definition: $definition');
}

// ----------------------------------------------------------------------------
// Example 4: The Golden Rule: Unique Keys Only
// ----------------------------------------------------------------------------
void example4_theGoldenRuleUnique() {
  Map<String, int> playerScores = {
    'Alice': 10,
    'Bob': 15
  };

  // Update Alice's existing score
  playerScores['Alice'] = 25;

  // Add a new player
  playerScores['Charlie'] = 30;
  print(playerScores);
  // Output: {Alice: 25, Bob: 15, Charlie: 30}
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Golden Rule: Unique Keys Only
// ----------------------------------------------------------------------------
// playerScores.containsKey('Alice')

// ----------------------------------------------------------------------------
// Example 5: Looping Through a Map
// ----------------------------------------------------------------------------
void example5_loopingThroughAMap() {
  Map<String, double> spaceMenu = {
    'Moon Burger': 5.99,
    'Star Fries': 2.50,
    'Comet Cola': 1.99
  };

  // 1. Loop through the Keys only
  print('--- Food Items ---');
  for (String foodName in spaceMenu.keys) {
    print(foodName);
  }

  // 2. Loop through the Values only
  print('\n--- Prices ---');
  for (double price in spaceMenu.values) {
    print('\$$price');
  }

  // 3. Loop through both Keys and Values
  print('\n--- Full Menu ---');
  for (var entry in spaceMenu.entries) {
    print('${entry.key} ........ \$${entry.value}');
  }
}

// ----------------------------------------------------------------------------
// Example 6: ✍️ Write & Modify: The Employee Directory
// ----------------------------------------------------------------------------
void example6_writeModifyTheEmployee() {
  // 1. Create a Map that connects employee names to office locations
  Map<String, String> employeeLocations = {
    'Alex': 'London',
    'Eagle': 'Tokyo',
    'Shadow': 'Paris'
  };

  print('--- Company Employee Directory ---');

  // 2. Update an employee's location
  employeeLocations['Eagle'] = 'New York';

  // 3. Add a new employee
  employeeLocations['Jordan'] = 'Cairo';

  // 4. Safely search for an employee who might be missing
  String searchTarget = 'Taylor';
  String location =
      employeeLocations[searchTarget] ?? 'Location not found.';

  print('Searching for $searchTarget: $location\n');

  // 5. Display the complete employee directory
  print('--- Employee Locations ---');

  for (var entry in employeeLocations.entries) {
    print('${entry.key} is currently in ${entry.value}.');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It.
// ----------------------------------------------------------------------------
// employeeLocations.remove('Shadow');

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 44: The Ultimate Data Dictionary: Understanding Maps');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Product Database ---');
  example1_recognizeTheProductDatabase();

  print('\n--- Example 2: 🧠 Predict: The Language Dictionary ---');
  example2_predictTheLanguageDictionary();

  print('\n--- Example 3: 🧠 Predict: The Language Dictionary ---');
  example3_predictTheLanguageDictionary();

  print('\n--- Example 4: The Golden Rule: Unique Keys Only ---');
  example4_theGoldenRuleUnique();

  print('\n--- Example 5: Looping Through a Map ---');
  example5_loopingThroughAMap();

  print('\n--- Example 6: ✍️ Write & Modify: The Employee Directory ---');
  example6_writeModifyTheEmployee();
}
