// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 47: Beyond the Basics: Advanced Collection Comparisons
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 47 - Beyond the Basics - Advanced Collection Comparisons.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Finding Common Keys (The Overlap)
// ----------------------------------------------------------------------------
void example1_recognizeFindingCommonKeys() {
  Map<String, bool> gamingAppUsers = {
    "Alice": true,
    "Bob": true,
    "Carol": true
  };

  Map<String, bool> chatAppUsers = {
    "Bob": true,
    "Carol": true,
    "David": true
  };

  print("Users in both apps:");

  // Check every user in the gaming app
  for (String user in gamingAppUsers.keys) {
    // Does the same user also exist in the chat app?
    if (chatAppUsers.containsKey(user)) {
      print("- $user");
    }
  }
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: Finding Unique Keys (The Difference)
// ----------------------------------------------------------------------------
void example2_predictFindingUniqueKeys() {
  Map<String, int> availableItems = {
    "Sword": 1,
    "Shield": 1,
    "Water Bottle": 5
  };

  Map<String, int> playerInventory = {
    "Sword": 1
  };

  print("Items the player has not collected yet:");

  // Check every available item
  for (String item in availableItems.keys) {
    // Does the player NOT have this item?
    if (!playerInventory.containsKey(item)) {
      print("- $item");
    }
  }
}

// ----------------------------------------------------------------------------
// Example 3: Set Intersection: Finding Common Items
// ----------------------------------------------------------------------------
void example3_setIntersectionFindingCommon() {
  Set<String> aliceInterests = {
    "Reading",
    "Gaming",
    "Cooking",
    "Hiking"
  };

  Set<String> bobInterests = {
    "Gaming",
    "Travel",
    "Cooking",
    "Photography"
  };

  // Find interests shared by both friends
  Set<String> common = aliceInterests.intersection(bobInterests);
  print("Common interests: $common");
}

// ----------------------------------------------------------------------------
// Example 4: Set Union: Combining All Items
// ----------------------------------------------------------------------------
void example4_setUnionCombiningAll() {
  Set<String> teamA = {"Alice", "Bob"};
  Set<String> teamB = {"Bob", "Charlie", "David"};

  // Combine all team members
  Set<String> allMembers = teamA.union(teamB);
  print("All team members: $allMembers");
}

// ----------------------------------------------------------------------------
// Example 5: Set Difference: Finding Unique Items
// ----------------------------------------------------------------------------
void example5_setDifferenceFindingUnique() {
  Set<String> availableColors = {
    "Red",
    "Green",
    "Blue",
    "Yellow"
  };

  Set<String> outOfStock = {"Green", "Yellow"};

  // Find colors that are not out of stock
  Set<String> inStock = availableColors.difference(outOfStock);
  print("In stock: $inStock");
}

// ----------------------------------------------------------------------------
// Example 6: Example: Compare Maps by Total Sum
// ----------------------------------------------------------------------------
// Add all the values in a Map
int sumOfValues(Map<String, int> collection) {
  int total = 0;

  // Add each value to the running total
  for (int value in collection.values) {
    total = total + value;
  }
  return total;
}

void example6_exampleCompareMapsBy() {
  Map<String, int> cartA = {
    "Book": 15,
    "Pen": 5
  };

  Map<String, int> cartB = {
    "Mug": 12,
    "Coffee": 10
  };

  bool cartAIsMoreExpensive =
      sumOfValues(cartA) > sumOfValues(cartB);

  print("Is Cart A more expensive? $cartAIsMoreExpensive");
}

// ----------------------------------------------------------------------------
// Example 7: Example: Find the Maximum Value
// ----------------------------------------------------------------------------
// Find the highest number in a Map
int? findHighestValue(Map<String, int> collection) {
  // Check whether the Map is empty
  if (collection.isEmpty) {
    return null;
  }

  // Start with the first value as the current maximum
  int currentMax = collection.values.first;

  // Check every value in the Map
  for (int score in collection.values) {
    if (score > currentMax) {
      currentMax = score;
    }
  }
  return currentMax;
}

void example7_exampleFindTheMaximum() {
  Map<String, int> playerHighScores = {
    "Alice": 100,
    "Bob": 150,
    "Carol": 120
  };

  int? highestScore = findHighestValue(playerHighScores);
  print("The highest score is: $highestScore");
}

// ----------------------------------------------------------------------------
// Example 8: Maps With Nullable Values
// ----------------------------------------------------------------------------
void example8_mapsWithNullableValues() {
  Map<String, int?> scores = {
    "Alice": 90,
    "Bob": null, // Bob didn't participate
    "Carol": 85,
  };

  int completedTests = 0;
  int totalSum = 0;

  // Check every score in the Map
  for (int? score in scores.values) {
    // Only use scores that are not null
    if (score != null) {
      completedTests++;
      totalSum = totalSum + score;
    }
  }

  // Make sure there is at least one completed test
  if (completedTests == 0) {
    print("No completed tests to average.");
    return;
  }

  // Calculate the average
  double average = totalSum / completedTests;
  print("Completed tests: $completedTests");
  print("Average score: $average");
}

// ----------------------------------------------------------------------------
// Example 9: Mistake: Modifying a Map During Iteration
// ----------------------------------------------------------------------------
void example9_mistakeModifyingAMap() {
  Map<String, int> scores = {
    "Alice": 90,
    "Bob": 85
  };

  for (String name in scores.keys) {
    int score = scores[name] ?? 0;

    if (score < 90) {
      scores.remove(name);
    }
  }
}

// ----------------------------------------------------------------------------
// Example 10: Mistake: Modifying a Map During Iteration
// ----------------------------------------------------------------------------
void example10_mistakeModifyingAMap() {
  Map<String, int> validScores = {
    "Alice": 90,
    "Bob": 85
  };

  // Remove entries where the score is below 90
  validScores.removeWhere((name, score) => score < 90);
  print(validScores);
}

// ----------------------------------------------------------------------------
// Example 11: ✍️ Write & Modify: Advanced Practical Example (Feature Flag System)
// ----------------------------------------------------------------------------
void example11_writeModifyAdvancedPractical() {
  // Features enabled or disabled in the application
  Map<String, bool> allAppFeatures = {
    "dark_mode": true,
    "notifications": true,
    "beta_chat": false
  };

  // Features this particular user is allowed to access
  Map<String, bool> userAllowedFeatures = {
    "dark_mode": true,
    "notifications": false,
    "beta_chat": true
  };

  print("Checking user access...\n");

  // Check every feature assigned to the user
  for (String feature in userAllowedFeatures.keys) {

    // Is the feature enabled in the application?
    bool isAppFeatureEnabled = allAppFeatures[feature] ?? false;

    // Is the user allowed to access this feature?
    bool isUserAllowed = userAllowedFeatures[feature] ?? false;

    // Both conditions must be true
    if (isAppFeatureEnabled && isUserAllowed) {
      print("✓ Access granted: $feature");
    } else {
      print("✗ Access denied: $feature");
    }
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 47: Beyond the Basics: Advanced Collection Comparisons');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Finding Common Keys (The Overlap) ---');
  example1_recognizeFindingCommonKeys();

  print('\n--- Example 2: 🧠 Predict: Finding Unique Keys (The Difference) ---');
  example2_predictFindingUniqueKeys();

  print('\n--- Example 3: Set Intersection: Finding Common Items ---');
  example3_setIntersectionFindingCommon();

  print('\n--- Example 4: Set Union: Combining All Items ---');
  example4_setUnionCombiningAll();

  print('\n--- Example 5: Set Difference: Finding Unique Items ---');
  example5_setDifferenceFindingUnique();

  print('\n--- Example 6: Example: Compare Maps by Total Sum ---');
  example6_exampleCompareMapsBy();

  print('\n--- Example 7: Example: Find the Maximum Value ---');
  example7_exampleFindTheMaximum();

  print('\n--- Example 8: Maps With Nullable Values ---');
  example8_mapsWithNullableValues();

  print('\n--- Example 9: Mistake: Modifying a Map During Iteration ---');
  example9_mistakeModifyingAMap();

  print('\n--- Example 10: Mistake: Modifying a Map During Iteration ---');
  example10_mistakeModifyingAMap();

  print('\n--- Example 11: ✍️ Write & Modify: Advanced Practical Example (Feature Flag System) ---');
  example11_writeModifyAdvancedPractical();
}
