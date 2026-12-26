// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 15: The Digital Switch: Understanding Boolean Values
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 15 - The Digital Switch Understanding Boolean Values.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Building a Boolean Box
// ----------------------------------------------------------------------------
// bool isRaining = true;
// bool hasPassword = false;
// bool isGameOver = false;
// bool isOnline = true;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Invisible Shield (Type Safety Returns!)
// ----------------------------------------------------------------------------
// bool isWinner = true;
//
// isWinner = 100;   // ❌ Error! 100 is an int.
// isWinner = 'yes'; // ❌ Error! 'yes' is a String.

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Text vs. Booleans (The Quotation Mark Trap)
// ----------------------------------------------------------------------------
// bool isReady = true;
// String message = 'true';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Capturing Questions in a Box
// ----------------------------------------------------------------------------
// int score = 120;
// print(score >= 100); // Prints true

// ----------------------------------------------------------------------------
// Example 1: Capturing Questions in a Box
// ----------------------------------------------------------------------------
void example1_capturingQuestionsInA() {
  int score = 120;

  // Check whether the player passed the level.
  bool hasPassed = score >= 100;
  print('Did the player pass the level? $hasPassed');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Capturing Questions in a Box
// ----------------------------------------------------------------------------
// bool hasPassed = score >= 100;

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Boolean Logic Game
// ----------------------------------------------------------------------------
void example2_predictTheBooleanLogic() {
  int lives = 3;

  // The player takes damage!
  lives = lives - 3;

  bool isDead = lives == 0;
  print(isDead);
}

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: The Vault Door
// ----------------------------------------------------------------------------
void example3_writeModifyTheVault() {
  // 1. Vault sensors
  int vaultCodeEntered = 1234;
  int correctCode = 9999;

  bool hasKeycard = true;

  // 2. Check whether the entered code is correct.
  bool isCodeCorrect = vaultCodeEntered == correctCode;

  // 3. Print the security report.
  print('--- VAULT SECURITY REPORT ---');
  print('Keycard Scanned: $hasKeycard');
  print('Correct Code Entered: $isCodeCorrect');

  // 4. A new code is entered!
  print('\n[ALERT: NEW CODE ENTERED]');
  vaultCodeEntered = 9999;

  // 5. Check the code again and update the result.
  isCodeCorrect = vaultCodeEntered == correctCode;
  print('Correct Code Entered: $isCodeCorrect');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Understand the Update
// ----------------------------------------------------------------------------
// isCodeCorrect = vaultCodeEntered == correctCode;

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 15: The Digital Switch: Understanding Boolean Values');
  print('============================================================');

  print('\n--- Example 1: Capturing Questions in a Box ---');
  example1_capturingQuestionsInA();

  print('\n--- Example 2: 🧠 Predict: The Boolean Logic Game ---');
  example2_predictTheBooleanLogic();

  print('\n--- Example 3: ✍️ Write & Modify: The Vault Door ---');
  example3_writeModifyTheVault();
}
