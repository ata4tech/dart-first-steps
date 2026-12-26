// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 43: The VIP Guest List: Understanding Sets and Unique Values
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 43 - The VIP Guest List - Understanding Sets and Unique Values.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The VIP Club
// ----------------------------------------------------------------------------
void example1_recognizeTheVipClub() {
  // Create a Set of Strings using curly braces
  Set<String> vipGuests = {"Alice", "Bob", "Charlie"};

  print("The Guest List: $vipGuests");
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Duplicate Crusher
// ----------------------------------------------------------------------------
void example2_predictTheDuplicateCrusher() {
  // The same fingerprint appears three times!
  Set<String> fingerprints = {
    "Scan 1",
    "Scan 2",
    "Scan 1",
    "Scan 3",
    "Scan 1"
  };
  print("Total unique scans saved: ${fingerprints.length}");
  print("The actual data: $fingerprints");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Duplicate Crusher
// ----------------------------------------------------------------------------
// {Scan 1, Scan 2, Scan 3}

// ----------------------------------------------------------------------------
// Example 3: Operation 1: Adding (`.add`)
// ----------------------------------------------------------------------------
void example3_operation1AddingAdd() {
  Set<String> colors = {"Red", "Blue"};
  colors.add("Green"); // Adds Green to the Set
  colors.add("Red");   // Ignored because Red already exists
  print(colors); // Output: {Red, Blue, Green}
}

// ----------------------------------------------------------------------------
// Example 4: Operation 2: Checking Membership (`.contains`)
// ----------------------------------------------------------------------------
void example4_operation2CheckingMembership() {
  Set<String> unlockedLevels = {"Level 1", "Level 2"};

  // Check whether Level 3 is unlocked
  bool canPlayLevel3 = unlockedLevels.contains("Level 3");
  print("Can the player access Level 3? $canPlayLevel3");
  // Output: false
}

// ----------------------------------------------------------------------------
// Example 5: Operation 3: Removing (`.remove`)
// ----------------------------------------------------------------------------
void example5_operation3RemovingRemove() {
  Set<String> fruits = {"Apple", "Banana", "Cherry"};

  // Remove Banana from the Set
  bool removed = fruits.remove("Banana");

  print("Was Banana removed? $removed");
  // Output: true

  print("Remaining: $fruits");
  // Output: {Apple, Cherry}
}

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Mistake 1: Trying to Use Index Numbers
// ----------------------------------------------------------------------------
// Set<String> vipGuests = {"Alice", "Bob", "Charlie"};
//
// // Error! A Set does not support Index access.
// print(vipGuests[0]);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Mistake 1: Trying to Use Index Numbers
// ----------------------------------------------------------------------------
// print(vipGuests.contains("Alice")); // true

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Mistake 3: Confusing an Empty Set with an Empty Map
// ----------------------------------------------------------------------------
// var mySet = {};

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Mistake 3: Confusing an Empty Set with an Empty Map
// ----------------------------------------------------------------------------
// Set<String> mySet = {};

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Mistake 3: Confusing an Empty Set with an Empty Map
// ----------------------------------------------------------------------------
// var mySet = <String>{};

// ----------------------------------------------------------------------------
// Example 6: ✍️ Write & Modify: The Pokedex Scanner
// ----------------------------------------------------------------------------
void example6_writeModifyThePokedex() {
  // 1. Create an empty Set that stores Strings
  Set<String> pokedex = <String>{};

  print("Scanning creatures...");

  // 2. The player scans different creatures
  pokedex.add("Charmander");
  pokedex.add("Squirtle");
  pokedex.add("Charmander"); // Duplicate ignored!
  pokedex.add("Bulbasaur");

  // 3. Print the number of unique creatures
  print("\nYou have discovered ${pokedex.length} unique creatures!");
  print("Pokedex Database: $pokedex");

  // 4. Check whether a creature has been discovered
  print("\nChecking database for 'Pikachu'...");

  if (pokedex.contains("Pikachu")) {
    print("Pikachu data found!");
  } else {
    print("Pikachu data missing. Keep searching!");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code.
// ----------------------------------------------------------------------------
// pokedex.add("Pikachu");

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code.
// ----------------------------------------------------------------------------
// Pikachu data found!

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 43: The VIP Guest List: Understanding Sets and Unique Values');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The VIP Club ---');
  example1_recognizeTheVipClub();

  print('\n--- Example 2: 🧠 Predict: The Duplicate Crusher ---');
  example2_predictTheDuplicateCrusher();

  print('\n--- Example 3: Operation 1: Adding (`.add`) ---');
  example3_operation1AddingAdd();

  print('\n--- Example 4: Operation 2: Checking Membership (`.contains`) ---');
  example4_operation2CheckingMembership();

  print('\n--- Example 5: Operation 3: Removing (`.remove`) ---');
  example5_operation3RemovingRemove();

  print('\n--- Example 6: ✍️ Write & Modify: The Pokedex Scanner ---');
  example6_writeModifyThePokedex();
}
