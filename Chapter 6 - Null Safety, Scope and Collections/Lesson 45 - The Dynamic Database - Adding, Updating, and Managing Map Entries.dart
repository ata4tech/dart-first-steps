// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 45: The Dynamic Database: Adding, Updating, and Managing Map Entries
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 45 - The Dynamic Database - Adding, Updating, and Managing Map Entries.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 1. Adding New Data (Building a New Locker)
// ----------------------------------------------------------------------------
void example1_part1addingnewdata() {
  Map<String, int> friendAges = {
    "Eileen": 10,
    "Omar": 12,
  };

  // Add a new friend and her age
  friendAges["Maryam"] = 11;
  print(friendAges);
}

// ----------------------------------------------------------------------------
// Example 2: 2. Updating Data (The Overwrite Rule)
// ----------------------------------------------------------------------------
void example2_part2updatingdatathe() {
  Map<String, int> friendAges = {
    "Eileen": 10,
    "Omar": 12,
  };

  // Update Eileen's age
  friendAges["Eileen"] = 11;
  print(friendAges);
}

// ----------------------------------------------------------------------------
// Example 3: 3. Adding Multiple Entries (`.addAll()`)
// ----------------------------------------------------------------------------
void example3_part3addingmultipleentries() {
  Map<String, int> friendAges = {
    "Eileen": 10,
  };

  // Add several friends at once
  friendAges.addAll({
    "Omar": 12,
    "Maryam": 11,
    "Yasmine": 13,
  });
  print(friendAges);
}

// ----------------------------------------------------------------------------
// Example 4: Remove One Entry (`.remove()`)
// ----------------------------------------------------------------------------
void example4_removeOneEntryRemove() {
  Map<String, int> scores = {
    "Alice": 90,
    "Bob": 85,
    "Carol": 92,
  };

  // Remove Bob from the Map
  scores.remove("Bob");
  print(scores);
}

// ----------------------------------------------------------------------------
// Example 5: Remove Entries Using a Rule (`.removeWhere()`)
// ----------------------------------------------------------------------------
void example5_removeEntriesUsingA() {
  Map<String, int> scores = {
    "Alice": 90,
    "Bob": 75,
    "Charlie": 60,
    "David": 85,
  };

  // Remove every player whose score is below 80
  scores.removeWhere((String name, int score) => score < 80);
  print(scores);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Remove Entries Using a Rule (`.removeWhere()`)
// ----------------------------------------------------------------------------
// scores.removeWhere((String name, int score) => score < 80);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 5. Safely Modifying Data (The Professional Pattern)
// ----------------------------------------------------------------------------
// scores["Charlie"] = scores["Charlie"] + 5;

// ----------------------------------------------------------------------------
// Example 6: 5. Safely Modifying Data (The Professional Pattern)
// ----------------------------------------------------------------------------
void example6_part5safelymodifyingdata() {
  Map<String, int> scores = {
    "Alice": 90,
    "Bob": 85,
  };

  // If Charlie doesn't exist, use 0 as his starting score
  scores["Charlie"] = (scores["Charlie"] ?? 0) + 5;
  print(scores);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 5. Safely Modifying Data (The Professional Pattern)
// ----------------------------------------------------------------------------
// scores["Charlie"] = (scores["Charlie"] ?? 0) + 5;

// ----------------------------------------------------------------------------
// Example 7: ✍️ Write & Modify: The Store Inventory
// ----------------------------------------------------------------------------
void example7_writeModifyTheStore() {
  // 1. Start with the morning inventory
  Map<String, int> inventory = {
    "Laptop": 15,
    "Mouse": 50,
  };

  print("Morning Inventory: $inventory");

  // 2. A delivery truck arrives with new stock!
  inventory.addAll({
    "Keyboard": 30,
    "Monitor": 20,
    "Webcam": 0, // No webcams arrived!
  });

  // 3. A customer buys 5 mice
  inventory["Mouse"] = 45;

  // 4. Remove products that have no stock
  inventory.removeWhere((String item, int stock) => stock == 0);

  print("Closing Inventory: $inventory");
  print("Total unique items in store: ${inventory.length}");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It.
// ----------------------------------------------------------------------------
// inventory["Tablet"] = (inventory["Tablet"] ?? 0) + 1;

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 45: The Dynamic Database: Adding, Updating, and Managing Map Entries');
  print('============================================================');

  print('\n--- Example 1: 1. Adding New Data (Building a New Locker) ---');
  example1_part1addingnewdata();

  print('\n--- Example 2: 2. Updating Data (The Overwrite Rule) ---');
  example2_part2updatingdatathe();

  print('\n--- Example 3: 3. Adding Multiple Entries (`.addAll()`) ---');
  example3_part3addingmultipleentries();

  print('\n--- Example 4: Remove One Entry (`.remove()`) ---');
  example4_removeOneEntryRemove();

  print('\n--- Example 5: Remove Entries Using a Rule (`.removeWhere()`) ---');
  example5_removeEntriesUsingA();

  print('\n--- Example 6: 5. Safely Modifying Data (The Professional Pattern) ---');
  example6_part5safelymodifyingdata();

  print('\n--- Example 7: ✍️ Write & Modify: The Store Inventory ---');
  example7_writeModifyTheStore();
}
