// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 14: Math and Logic: Understanding Operators and Expressions
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 14 - Math and Logic - Understanding Operators and Expressions.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: What Is an Expression?
// ----------------------------------------------------------------------------
void example1_whatIsAnExpression() {
  int age = 12;
  print(age + 1);
}

// ----------------------------------------------------------------------------
// Example 2: The Division Operator (`/`)
// ----------------------------------------------------------------------------
void example2_theDivisionOperator() {
  double result = 10 / 2;
  print(result);
}

// ----------------------------------------------------------------------------
// Example 3: The Remainder Operator (`%`)
// ----------------------------------------------------------------------------
void example3_theRemainderOperator() {
  int leftoverPizza = 10 % 3;
  print(leftoverPizza);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Remainder Operator (`%`)
// ----------------------------------------------------------------------------
// print(12 % 4);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Assignment Operator (`=`)
// ----------------------------------------------------------------------------
// int score = 100;

// ----------------------------------------------------------------------------
// Example 4: The Assignment Operator (`=`)
// ----------------------------------------------------------------------------
void example4_theAssignmentOperator() {
  int score = 100;

  // Increase the score by 20!
  score = score + 20;

  print(score);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Assignment Operator (`=`)
// ----------------------------------------------------------------------------
// score = score + 20;

// ----------------------------------------------------------------------------
// Example 5: The Double Equals (`==`)
// ----------------------------------------------------------------------------
void example5_theDoubleEquals() {
  int lives = 0; // Assigns 0 to lives.

  print(lives == 0); // Checks whether lives is equal to 0.
}

// ----------------------------------------------------------------------------
// Example 6: The Not Equals (`!=`)
// ----------------------------------------------------------------------------
void example6_theNotEquals() {
  int score = 80;

  print(score != 100);
}

// ----------------------------------------------------------------------------
// Example 7: 🧠 Predict: The Math Quiz
// ----------------------------------------------------------------------------
void example7_predictTheMathQuiz() {
  int a = 10;
  int b = 5;

  print(a + b);
  print(a % 3);
  print(a > b);
  print(a == b);
}

// ----------------------------------------------------------------------------
// Example 8: ✍️ Write & Modify: The Shop Register
// ----------------------------------------------------------------------------
void example8_writeModifyTheShop() {
  // 1. The shop inventory
  int skinPrice = 150;
  int gamePassPrice = 25;
  int playerGold = 200;

  // 2. The player buys 1 character skin and 2 game passes
  int totalCost = skinPrice + (gamePassPrice * 2);

  print('--- SHOP RECEIPT ---');
  print('Total Cost: $totalCost gold');
  print('Player Wallet: $playerGold gold');

  // 3. Can the player afford this purchase?
  print('Can afford? ${playerGold >= totalCost}');

  // 4. Complete the purchase and update the player's gold
  playerGold = playerGold - totalCost;

  print('\nTransaction Complete!');
  print('Remaining Gold: $playerGold');

  // 5. Is the player's wallet empty?
  print('Is player broke? ${playerGold == 0}');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 14: Math and Logic: Understanding Operators and Expressions');
  print('============================================================');

  print('\n--- Example 1: What Is an Expression? ---');
  example1_whatIsAnExpression();

  print('\n--- Example 2: The Division Operator (`/`) ---');
  example2_theDivisionOperator();

  print('\n--- Example 3: The Remainder Operator (`%`) ---');
  example3_theRemainderOperator();

  print('\n--- Example 4: The Assignment Operator (`=`) ---');
  example4_theAssignmentOperator();

  print('\n--- Example 5: The Double Equals (`==`) ---');
  example5_theDoubleEquals();

  print('\n--- Example 6: The Not Equals (`!=`) ---');
  example6_theNotEquals();

  print('\n--- Example 7: 🧠 Predict: The Math Quiz ---');
  example7_predictTheMathQuiz();

  print('\n--- Example 8: ✍️ Write & Modify: The Shop Register ---');
  example8_writeModifyTheShop();
}
