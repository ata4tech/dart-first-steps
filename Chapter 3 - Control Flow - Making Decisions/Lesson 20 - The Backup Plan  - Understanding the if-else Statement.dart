// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 3 — Control Flow: Making Decisions
// Lesson:  Lesson 20: The Backup Plan: Understanding the `if-else` Statement
// Run:     dart run "Chapter 3 - Control Flow - Making Decisions/Lesson 20 - The Backup Plan  - Understanding the if-else Statement.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Blueprint: Building the Fork in the Road
// ----------------------------------------------------------------------------
// if (condition) {
//   // PLAN A: Runs only if the condition is TRUE
// } else {
//   // PLAN B: Runs only if the condition is FALSE
// }

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Rollercoaster Ride
// ----------------------------------------------------------------------------
void example1_recognizeTheRollercoasterRide() {
  int riderHeight = 110;

  // The gatekeeper checks the rider's height!
  if (riderHeight >= 120) {
    // PLAN A
    print("Welcome aboard the Dragon Coaster! 🐉");
  } else {
    // PLAN B
    print("Sorry, you need to grow a little taller first! 📏");
  }
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Locked Treasure Chest
// ----------------------------------------------------------------------------
void example2_predictTheLockedTreasure() {
  bool hasSilverKey = true;

  if (hasSilverKey == true) {
    print("The chest creaks open... You found a bag of gold coins! 🪙");
  } else {
    print("The chest is locked tight. Keep searching! 🔍");
  }

  print("Game saved.");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Locked Treasure Chest
// ----------------------------------------------------------------------------
// bool hasSilverKey = false;

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: The Space Pet Feeder
// ----------------------------------------------------------------------------
void example3_writeModifyTheSpace() {
  // 1. Check our food supply
  int spaceKibble = 5;

  // 2. Decide whether to feed the puppy
  if (spaceKibble > 0) {
    print("Feeding the Alien Puppy! 🐶🛸");
  } else {
    print("ALERT: Food empty! Ordering more from Earth. 🚨");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// int spaceKibble = 5;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// int spaceKibble = 0;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 3: Customize It
// ----------------------------------------------------------------------------
// print("Oh no! The puppy is going to eat my homework!");

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 20: The Backup Plan: Understanding the `if-else` Statement');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Rollercoaster Ride ---');
  example1_recognizeTheRollercoasterRide();

  print('\n--- Example 2: 🧠 Predict: The Locked Treasure Chest ---');
  example2_predictTheLockedTreasure();

  print('\n--- Example 3: ✍️ Write & Modify: The Space Pet Feeder ---');
  example3_writeModifyTheSpace();
}
