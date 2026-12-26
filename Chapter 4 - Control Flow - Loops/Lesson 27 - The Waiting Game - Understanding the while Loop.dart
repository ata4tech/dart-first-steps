// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 4 — Control Flow: Loops
// Lesson:  Lesson 27: The Waiting Game: Understanding the `while` Loop
// Run:     dart run "Chapter 4 - Control Flow - Loops/Lesson 27 - The Waiting Game - Understanding the while Loop.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Blueprint: 4 Gears in a New Arrangement
// ----------------------------------------------------------------------------
// // 1. The Starting Point
// int counter = 0;
//
// // 2. The Condition (The Gatekeeper)
// while (counter < 5) {
//
//   // 3. The Action
//   // Code you want to repeat goes here
//
//   // 4. The Update (The Escape Route!)
//   counter++;
// }

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Keeping the Game Running
// ----------------------------------------------------------------------------
void example1_recognizeKeepingTheGame() {
  // 1. Starting Point: The character starts with 3 health points.
  int healthPoints = 3;

  // 2. Condition: Keep going while the character has health points.
  while (healthPoints > 0) {

    // 3. Action: The character takes damage!
    print("The character took damage!");

    // 4. Update: Reduce the health points by 1.
    healthPoints--;
    print("Remaining health points: $healthPoints");
  }
  print("Game Over!");
}

// ----------------------------------------------------------------------------
// Example 2: 🚨 The Infinite Loop Trap
// ----------------------------------------------------------------------------
void example2_theInfiniteLoopTrap() {
  int waterLevel = 0;

  // Keep filling while the water level is below 10.
  while (waterLevel < 10) {
    print("Filling the pool...");
    // We forgot to increase waterLevel!
  }
}

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: Adding a Health Warning
// ----------------------------------------------------------------------------
void example3_predictAddingAHealth() {
  int healthPoints = 100;
  while (healthPoints > 0) {
    healthPoints -= 10;

    if (healthPoints <= 30) {
      print("WARNING! Your health is getting low! ❤️");
    } else {
      print("You are still fighting! Health: $healthPoints");
    }
  }
  print("Game Over!");
}

// ----------------------------------------------------------------------------
// Example 4: ✍️ Write & Modify: Protect the Character
// ----------------------------------------------------------------------------
void example4_writeModifyProtectThe() {
  // 1. Starting Point
  int shieldPower = 100;

  // 2. Condition: Keep going while the shield has power.
  while (shieldPower > 0) {
    print("Shields holding at $shieldPower%");

    // 3 & 4. Action and Update: Take 25 points of damage.
    shieldPower -= 25;
  }
  print("Oh no! Shields are down! Brace for impact! 💥");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// shieldPower -= 25;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// "CRITICAL ALERT! Shields almost gone!"

// ----------------------------------------------------------------------------
// Example 5: Pro-Tip: The Emergency Brake (`break`)
// ----------------------------------------------------------------------------
void example5_proTipTheEmergency() {
  int searchAttempts = 0;
  bool itemFound = false;

  while (!itemFound) {
    print("Searching for the hidden item...");
    searchAttempts++;

    // Stop the search if the item is found or 100 attempts are reached.
    if (searchAttempts >= 100) {
      print("Search limit reached! Returning to the game.");
      break;
    }
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 27: The Waiting Game: Understanding the `while` Loop');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Keeping the Game Running ---');
  example1_recognizeKeepingTheGame();

  print('\n--- Example 2: 🚨 The Infinite Loop Trap ---');
  example2_theInfiniteLoopTrap();

  print('\n--- Example 3: 🧠 Predict: Adding a Health Warning ---');
  example3_predictAddingAHealth();

  print('\n--- Example 4: ✍️ Write & Modify: Protect the Character ---');
  example4_writeModifyProtectThe();

  print('\n--- Example 5: Pro-Tip: The Emergency Brake (`break`) ---');
  example5_proTipTheEmergency();
}
