// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 10: The Shape of Data: Understanding Data Types in Dart
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 10 - The Shape of Data - Understanding Data Types in Dart.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lesson 10: The Shape of Data: Understanding Data Types in Dart
// ----------------------------------------------------------------------------
// String name = 'Maya';
// int score = 100;
// double speed = 12.5;
// bool isReady = true;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): What Is a Data Type?
// ----------------------------------------------------------------------------
// int score = 100;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): What Is a Data Type?
// ----------------------------------------------------------------------------
// bool isReady = true;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Does the Data Type Matter?
// ----------------------------------------------------------------------------
// int playerCoins = 50;
// String playerName = 'Nova';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Does the Data Type Matter?
// ----------------------------------------------------------------------------
// playerCoins = playerCoins + 10;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Does the Data Type Matter?
// ----------------------------------------------------------------------------
// playerName = playerName + 10;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Invisible Shield: Type Safety
// ----------------------------------------------------------------------------
// int age = 15;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Invisible Shield: Type Safety
// ----------------------------------------------------------------------------
// age = 'fifteen';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Type vs. Value
// ----------------------------------------------------------------------------
// int score = 100;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Type vs. Value
// ----------------------------------------------------------------------------
// score = 200;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Wait, What About `var`?
// ----------------------------------------------------------------------------
// var score = 100;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Wait, What About `var`?
// ----------------------------------------------------------------------------
// var score = 100;

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Wait, What About `var`?
// ----------------------------------------------------------------------------
// var score = 100;
// score = 'one hundred'; // Error!

// ----------------------------------------------------------------------------
// Example 1: ✍️ Write & Modify: The Player Profile
// ----------------------------------------------------------------------------
void example1_writeModifyThePlayer() {
  // 1. Choose the correct type for each variable.
  String playerName = 'Alex';
  int level = 5;
  double healthPoints = 99.5;
  bool hasHelmet = true;

  // 2. Print the player profile.
  print('--- PLAYER PROFILE ---');
  print('Name: $playerName');
  print('Level: $level');
  print('HP: $healthPoints');
  print('Has Helmet: $hasHelmet');

  // 3. The player takes damage and loses the helmet.
  healthPoints = 45.0;
  hasHelmet = false;

  // 4. Print the updated information.
  print('\n--- UPDATE ---');
  print('$playerName took damage!');
  print('New HP: $healthPoints');
  print('Has Helmet: $hasHelmet');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Sabotage! 🚨
// ----------------------------------------------------------------------------
// hasHelmet = 'Yes';

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 10: The Shape of Data: Understanding Data Types in Dart');
  print('============================================================');

  print('\n--- Example 1: ✍️ Write & Modify: The Player Profile ---');
  example1_writeModifyThePlayer();
}
