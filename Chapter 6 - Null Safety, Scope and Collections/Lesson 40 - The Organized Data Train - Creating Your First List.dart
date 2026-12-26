// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 40: The Organized Data Train: Creating Your First List
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 40 - The Organized Data Train - Creating Your First List.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lesson 40: The Organized Data Train: Creating Your First List
// ----------------------------------------------------------------------------
// String user1 = "Ahmed";
// String user2 = "Maryam";
// String user3 = "Omar";
// String user4 = "Layla";
// String user5 = "Khalid";

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The List Blueprint
// ----------------------------------------------------------------------------
void example1_recognizeTheListBlueprint() {
  List<String> chatUsers = ["Ahmed", "Maryam", "Omar", "Layla", "Khalid"];
  print("Active users: $chatUsers");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: LIST_ELEMENT_TYPE_NOT_ASSIGNABLE)): 🧠 Predict: The Strict Bouncer
// ----------------------------------------------------------------------------
// void main() {
//   List<int> highScores = [9500, 8200, "Seven Thousand", 4100];
//   print(highScores);
// }

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Player's Inventory
// ----------------------------------------------------------------------------
void example2_writeModifyThePlayer() {
  // 1. A List of text (Strings) for the backpack
  List<String> inventory = ["Water Bottle", "First Aid Kit", "Treasure Map"];

  // 2. A List of whole numbers (ints) for the level scores
  List<int> levelScores = [1500, 3200, 850];

  // 3. A List of true/false values (bools) for challenge completion
  List<bool> challengesFinished = [true, true, false];

  // Print all three Lists!
  print("Player Inventory: $inventory");
  print("Level Scores: $levelScores");
  print("Challenges Status: $challengesFinished");
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 40: The Organized Data Train: Creating Your First List');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The List Blueprint ---');
  example1_recognizeTheListBlueprint();

  print('\n--- Example 2: ✍️ Write & Modify: The Player\'s Inventory ---');
  example2_writeModifyThePlayer();
}
