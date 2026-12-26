// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 12: Counting Apples: Working with Integers in Dart
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 12 - Counting Apples - Working with Integers in Dart.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Building an `int` Box
// ----------------------------------------------------------------------------
// int books = 40;
// int score = 100;
// int lives = 3;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Building an `int` Box
// ----------------------------------------------------------------------------
// int availableBooks = 0;
// int temperatureChange = -5;

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Updating the Score
// ----------------------------------------------------------------------------
void example1_recognizeUpdatingTheScore() {
  int score = 10;
  print(score); // Prints 10
  score = 20;
  print(score); // Prints 20
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: Updating the Score
// ----------------------------------------------------------------------------
// int lives = 3;
// lives = 2; // The player lost a life!
// lives = 1; // The player lost another life!

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Final Value
// ----------------------------------------------------------------------------
void example2_predictTheFinalValue() {
  int books = 10;
  int members = 25;
  books = 8;
  members = 30;
  books = 6;
}

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): When `int` Is Not Enough
// ----------------------------------------------------------------------------
// int weight = 4.5; // Error!

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: The Arcade Master
// ----------------------------------------------------------------------------
void example3_writeModifyTheArcade() {
  // 1. Set up the starting arcade values!
  int tokensInserted = 0;
  int playerLives = 3;
  int currentScore = 0;
  int highLevelReached = 1;

  // 2. The player inserts a token and starts playing!
  tokensInserted = 1;

  print('Game Started! Tokens: $tokensInserted');
  print('Lives: $playerLives | Score: $currentScore');

  // 3. The player defeats the first boss!
  playerLives = 4; // They found an extra life!
  currentScore = 5000;
  highLevelReached = 2;

  // 4. Print the updated game information!
  print('\n--- LEVEL COMPLETE ---');
  print('Level Reached: $highLevelReached');
  print('Current Score: $currentScore');
  print('Lives Remaining: $playerLives');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 12: Counting Apples: Working with Integers in Dart');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Updating the Score ---');
  example1_recognizeUpdatingTheScore();

  print('\n--- Example 2: 🧠 Predict: The Final Value ---');
  example2_predictTheFinalValue();

  print('\n--- Example 3: ✍️ Write & Modify: The Arcade Master ---');
  example3_writeModifyTheArcade();
}
