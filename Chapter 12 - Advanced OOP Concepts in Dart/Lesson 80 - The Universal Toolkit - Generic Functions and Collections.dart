// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 12 — Advanced OOP Concepts in Dart
// Lesson:  Lesson 80: The Universal Toolkit: Generic Functions and Collections
// Run:     dart run "Chapter 12 - Advanced OOP Concepts in Dart/Lesson 80 - The Universal Toolkit - Generic Functions and Collections.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Part 1: The VIP Deduplicator (`Set<T>`)
// ----------------------------------------------------------------------------
// ["dart", "flutter", "dart"]

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Universal Filter
// ----------------------------------------------------------------------------
// The function returns a Set containing values of type T.
// It accepts a List containing values of the same type T.
Set<T> makeUnique<T>(List<T> messyList) {
  // Create an empty Set of type T.
  Set<T> cleanSet = <T>{};

  // Add each item to the Set.
  // Any duplicate values are ignored automatically.
  for (T item in messyList) {
    cleanSet.add(item);
  }
  return cleanSet;
}

void example1_recognizeTheUniversalFilter() {
  // Dart determines that T is int.
  List<int> rawScores = [100, 85, 100, 92, 85];
  Set<int> cleanScores = makeUnique(rawScores);
  print(cleanScores); // Output: {100, 85, 92}

  // Dart determines that T is String.
  List<String> rawTags = ["dart", "flutter", "dart", "web"];
  Set<String> cleanTags = makeUnique(rawTags);
  print(cleanTags); // Output: {dart, flutter, web}
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Part 2: The Safe Extractor (`Map<K, V>`)
// ----------------------------------------------------------------------------
// Map<String, int> scores = {
//   "Alice": 95,
//   "Bob": 82,
// };

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Backup Plan
// ----------------------------------------------------------------------------
// K represents the key type.
// V represents the value type.
V getWithBackup<K, V>(
  Map<K, V> database,
  K searchKey,
  V backupValue,
) {
  // Return the stored value, or the backup if the key is missing.
  return database[searchKey] ?? backupValue;
}

void example2_predictTheBackupPlan() {
  // Keys are Strings, and values are integers.
  Map<String, int> scores = {
    "Alice": 95,
    "Bob": 82,
  };

  int charlieScore = getWithBackup(scores, "Charlie", 0);
  print("Charlie's Score: $charlieScore");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Part 3: The Wildcard (`dynamic`)
// ----------------------------------------------------------------------------
// {
//   "username": "coder_pro",
//   "age": 28,
//   "isPremium": true
// }

// ----------------------------------------------------------------------------
// Example 3: Part 3: The Wildcard (`dynamic`)
// ----------------------------------------------------------------------------
void example3_part3TheWildcard() {
  // Keys must be Strings.
  // Values can have different data types.
  Map<String, dynamic> internetData = {
    "username": "coder_pro",
    "age": 28,
    "isPremium": true,
  };
  print("Welcome back, ${internetData['username']}!");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Part 3: The Wildcard (`dynamic`)
// ----------------------------------------------------------------------------
// Map<String, dynamic> internetData

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Shared Inventory
// ----------------------------------------------------------------------------
// // TODO 1: Examine the findOverlap signature below, then complete TODO 2.
// // It should use the <T> type parameter.
// // It should return a Set<T>.
// // It should accept two parameters: Set<T> setA and Set<T> setB.
//
// Set<T> findOverlap<T>(Set<T> setA, Set<T> setB) {
//   // TODO 2: Return the intersection of setA and setB.
//
// }
//
// void main() {
//   print("=== INVENTORY OVERLAP ===");
//
//   // Player 1 and Player 2's colored gems.
//   Set<String> p1Gems = {"Ruby", "Sapphire", "Emerald"};
//   Set<String> p2Gems = {"Topaz", "Sapphire", "Amethyst"};
//
//   // TODO 3: Call findOverlap with the two Gem Sets.
//   // Store the result and print it.
//
//
//   // Player 1 and Player 2's unlocked level IDs.
//   Set<int> p1Levels = {1, 2, 3, 4, 5};
//   Set<int> p2Levels = {4, 5, 6, 7, 8};
//
//   // TODO 4: Call findOverlap with the two Level Sets.
//   // Store the result and print it.
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer
// ----------------------------------------------------------------------------
// 1 & 2. Create the generic function.
Set<T> findOverlap<T>(Set<T> setA, Set<T> setB) {
  return setA.intersection(setB);
}

void example4_checkYourAnswerSolution() {
  print("=== INVENTORY OVERLAP ===");

  // Player 1 and Player 2's colored gems.
  Set<String> p1Gems = {"Ruby", "Sapphire", "Emerald"};
  Set<String> p2Gems = {"Topaz", "Sapphire", "Amethyst"};

  // 3. Find the shared gems.
  Set<String> commonGems = findOverlap(p1Gems, p2Gems);
  print("Shared Gems: $commonGems");

  // Player 1 and Player 2's unlocked level IDs.
  Set<int> p1Levels = {1, 2, 3, 4, 5};
  Set<int> p2Levels = {4, 5, 6, 7, 8};

  // 4. Find the shared levels.
  Set<int> commonLevels = findOverlap(p1Levels, p2Levels);
  print("Shared Levels: $commonLevels");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// findOverlap(p1Gems, p2Levels);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 80: The Universal Toolkit: Generic Functions and Collections');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Universal Filter ---');
  example1_recognizeTheUniversalFilter();

  print('\n--- Example 2: 🧠 Predict: The Backup Plan ---');
  example2_predictTheBackupPlan();

  print('\n--- Example 3: Part 3: The Wildcard (`dynamic`) ---');
  example3_part3TheWildcard();

  print('\n--- Exercise Solution: Check Your Answer ---');
  example4_checkYourAnswerSolution();
}
