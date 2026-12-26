// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 4 — Control Flow: Loops
// Lesson:  Lesson 29: The Conveyor Belt: Iterating Through Collections with `for-in`
// Run:     dart run "Chapter 4 - Control Flow - Loops/Lesson 29 - The Conveyor Belt - Iterating Through Collections with for-in.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Blueprint: Building the Conveyor Belt
// ----------------------------------------------------------------------------
// for (var item in collection) {
//   // Do something with the current item!
// }

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Reading a Test Password
// ----------------------------------------------------------------------------
void example1_recognizeReadingATest() {
  String password = 'Code';

  // 1. Split the password into individual characters
  for (var letter in password.split('')) {

    // 2. Print the current character
    print('Password character: $letter');
  }
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: Classifying Password Characters
// ----------------------------------------------------------------------------
void example2_predictClassifyingPasswordCharacters() {
  String password = 'Code 902!';

  for (var char in password.split('')) {
    // Check whether the character is a letter
    if (char.toUpperCase() != char.toLowerCase()) {

      // Check whether the letter is uppercase
      if (char == char.toUpperCase()) {
        print('$char is an uppercase letter');
      } else {
        print('$char is a lowercase letter');
      }

    } else {
      print('$char is not a letter');
    }
  }
}

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: The Vault Password Checker
// ----------------------------------------------------------------------------
void example3_writeModifyTheVault() {
  String vaultPassword = 'Code 902!';
  int digitCount = 0;

  print('Scanning password...\n');

  for (var char in vaultPassword.split('')) {
    // Rule 1: Is it a digit?
    if ('0123456789'.contains(char)) {
      print('Found a number: $char');
      digitCount++;

    // Rule 2: Is it a letter?
    } else if (char.toUpperCase() != char.toLowerCase()) {
      print('Found a letter: $char');

    // Rule 3: Anything else is a symbol or space
    } else {
      print('Found a special symbol: $char');
    }
  }
  print('\nScan Complete! Total numbers found: $digitCount');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 29: The Conveyor Belt: Iterating Through Collections with `for-in`');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Reading a Test Password ---');
  example1_recognizeReadingATest();

  print('\n--- Example 2: 🧠 Predict: Classifying Password Characters ---');
  example2_predictClassifyingPasswordCharacters();

  print('\n--- Example 3: ✍️ Write & Modify: The Vault Password Checker ---');
  example3_writeModifyTheVault();
}
