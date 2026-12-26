// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 100: The Input Validator: Capturing and Validating User Input
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 100 - The Input Validator - Capturing and Validating User Input.dart"
// ============================================================================

import 'dart:io';

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Interrogation
// ----------------------------------------------------------------------------
void example1_recognizeTheInterrogation() {
  print('=== SECURITY CHECKPOINT ===');

  // Ask a question without moving to a new line
  stdout.write('Please state your name: ');

  // Wait for the user to enter a response
  String? rawInput = stdin.readLineSync();

  print('Access Granted, Welcome $rawInput!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Janitor (`trim` and `??`)
// ----------------------------------------------------------------------------
// '   Alex   '

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Janitor (`trim` and `??`)
// ----------------------------------------------------------------------------
// String cleanInput = stdin.readLineSync()?.trim() ?? '';

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Bouncer's Secret Code
// ----------------------------------------------------------------------------
void example2_predictTheBouncerS() {
  // The secret pattern!
  RegExp zipPattern = RegExp(r'^\d{5}$');

  // Check three different inputs
  print(zipPattern.hasMatch('80522'));
  print(zipPattern.hasMatch('1234'));
  print(zipPattern.hasMatch('80522HELLO'));
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Bouncer's Secret Code
// ----------------------------------------------------------------------------
// r'^\d{5}$'

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Unbreakable Loop
// ----------------------------------------------------------------------------
// import 'dart:io';
//
// // 1. Check whether a ZIP code is valid
// bool isZipValid(String zip) {
//   // TODO 1: Create a RegExp pattern for exactly 5 digits.
//   // Use ^ for the beginning and $ for the end.
//
//   // TODO 2: Return regex.hasMatch(zip).
//
// }
//
// // 2. Keep asking until the user enters a valid ZIP code
// String getValidZip() {
//   String userInput = '';
//
//   // A do-while loop runs at least once
//   do {
//     // TODO 3: Display 'Enter a 5-digit ZIP code: '
//     // Use stdout.write().
//
//     // TODO 4: Read the user's input.
//     // Use stdin.readLineSync()?.trim() ?? ''
//     // Store the result in userInput.
//
//     // TODO 5: If the ZIP code is invalid, display an error message.
//
//   // TODO 6: Repeat while the ZIP code is invalid.
//   } while ();
//
//   return userInput;
// }
//
// void main() {
//   print('=== ELITE WEATHER CLI ===');
//
//   // TODO 7: Call getValidZip() and store the result in safeZip.
//
//   print('\n[SUCCESS] Network cleared to search for: $safeZip');
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
bool isZipValid(String zip) {
  // 1 & 2. Create and check the pattern
  RegExp regex = RegExp(r'^\d{5}$');
  return regex.hasMatch(zip);
}

String getValidZip() {
  String userInput = '';

  do {
    // 3. Ask the user for a ZIP code
    stdout.write('Enter a 5-digit ZIP code: ');

    // 4. Read and clean the input
    userInput = stdin.readLineSync()?.trim() ?? '';

    // 5. Display an error if the input is invalid
    if (!isZipValid(userInput)) {
      print('❌ Invalid format. Please enter exactly 5 digits.\n');
    }

  // 6. Repeat until the input is valid
  } while (!isZipValid(userInput));

  return userInput;
}

void example3_checkYourAnswerSolution() {
  print('=== ELITE WEATHER CLI ===');

  // 7. Get the validated ZIP code
  String safeZip = getValidZip();

  print('\n[SUCCESS] Network cleared to search for: $safeZip');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// RegExp regex = RegExp(r'^\d{5}(-\d{4})?$');

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 100: The Input Validator: Capturing and Validating User Input');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Interrogation ---');
  example1_recognizeTheInterrogation();

  print('\n--- Example 2: 🧠 Predict: The Bouncer\'s Secret Code ---');
  example2_predictTheBouncerS();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example3_checkYourAnswerSolution();
}
