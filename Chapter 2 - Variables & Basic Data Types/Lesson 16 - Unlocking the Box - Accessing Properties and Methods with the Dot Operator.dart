// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 16: Unlocking the Box: Accessing Properties and Methods with the Dot Operator
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 16 - Unlocking the Box - Accessing Properties and Methods with the Dot Operator.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Dot Connects a Value to a Tool
// ----------------------------------------------------------------------------
// String name = 'Maya';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Dot Connects a Value to a Tool
// ----------------------------------------------------------------------------
// print(name.length);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Tool Type 1: Properties (Getting Information)
// ----------------------------------------------------------------------------
// String message = 'Hello, Dart!';
// print(message.length); // Prints 12

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Tool Type 2: Methods (Performing Actions)
// ----------------------------------------------------------------------------
// String name = 'Maya';
// print(name.toUpperCase());

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Method Result
// ----------------------------------------------------------------------------
void example1_predictTheMethodResult() {
  String hero = 'Batman';

  // Convert the name to uppercase and store the result!
  String shoutingHero = hero.toUpperCase();
  print(shoutingHero); // Prints 'BATMAN'
  print(hero);         // What will this print?
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Different Boxes Have Different Tools
// ----------------------------------------------------------------------------
// String word = 'Dart';
// print(word.length); // Prints 4

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Different Boxes Have Different Tools
// ----------------------------------------------------------------------------
// int score = 100;
// print(score.length); // Error!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Search Tool: `contains()`
// ----------------------------------------------------------------------------
// String message = 'Welcome to Dart';
// print(message.contains('Dart'));

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Search Tool: `contains()`
// ----------------------------------------------------------------------------
// String password = 'SecretPassword123';
//
// // Does the password contain the number 1?
// bool hasNumberOne = password.contains('1');
// print('Does the password contain 1? $hasNumberOne');

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Password Checker
// ----------------------------------------------------------------------------
void example2_writeModifyThePassword() {
  // 1. The agent enters a password
  String enteredPassword = 'AgentZero';

  // 2. Check the password length using a property
  int passwordLength = enteredPassword.length;

  // 3. Check whether the password contains a specific word
  bool hasAgentPrefix = enteredPassword.contains('Agent');

  // 4. Convert the password to uppercase using a method
  String databaseEntry = enteredPassword.toUpperCase();

  // 5. Print the security report
  print('--- SECURITY REPORT ---');
  print('Original Input: $enteredPassword');
  print('Character Count: $passwordLength');
  print('Contains "Agent": $hasAgentPrefix');
  print('Saved to Database as: $databaseEntry');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 16: Unlocking the Box: Accessing Properties and Methods with the Dot Operator');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Method Result ---');
  example1_predictTheMethodResult();

  print('\n--- Example 2: ✍️ Write & Modify: The Password Checker ---');
  example2_writeModifyThePassword();
}
