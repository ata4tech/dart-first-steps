// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 15 — Project : Building a Smart Calculator
// Lesson:  Lesson 108: The Scientist: Building the Core Mathematical Engine
// Run:     dart run "Chapter 15 - Project - Building a Smart Calculator/Lesson 108 - The Scientist - Building the Core Mathematical Engine.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Shared Declarations: 👀 Recognize: The Four Operations
// ----------------------------------------------------------------------------
// The Scientist's Recipes!

// 1. Addition
double add(double a, double b) {
  return a + b;
}

// 2. Subtraction
double subtract(double a, double b) {
  return a - b;
}

// 3. Multiplication
double multiply(double a, double b) {
  return a * b;
}

// ----------------------------------------------------------------------------
// Shared Declarations: 🧠 Predict: The Division Bouncer
// ----------------------------------------------------------------------------
double divide(double a, double b) {
  // THE BOUNCER!
  if (b == 0) {
    // Stop the function and report an error.
    throw ArgumentError('Division by zero is not allowed.');
  }

  // If the divisor is valid, perform the calculation.
  return a / b;
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Engine Diagnostics
// ----------------------------------------------------------------------------
// // Assume the add(), subtract(), multiply(), and divide()
// // functions are already defined above main().
//
// void main() {
//   print('========================================');
//   print('   RUNNING CALCULATION ENGINE TESTS');
//   print('========================================\n');
//
//   // TODO 1: Call add() with 15.5 and 4.5. Print the result!
//
//
//   // TODO 2: Call subtract() with 20.0 and 8.5. Print the result!
//
//
//   // TODO 3: Call multiply() with 6.0 and 7.0. Print the result!
//
//
//   // TODO 4: Call divide() with 50.0 and 4.0. Print the result!
//
//
//   print('\nTesting Division by Zero Guard Clause...');
//
//   // TODO 5: Use try/catch to test division by zero!
//   try {
//     // Call divide() with 10.0 and 0.0!
//
//
//     print('FAILURE: Guard clause did not intercept zero divisor.');
//   } catch (error) {
//     // Catch the error and print it!
//     print('SUCCESS: Intercepted expected exception -> $error');
//   }
//
//   print('\n========================================');
//   print('       ALL ENGINE TESTS COMPLETED');
//   print('========================================');
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
void example1_checkYourAnswerSolution() {
  print('========================================');
  print('   RUNNING CALCULATION ENGINE TESTS');
  print('========================================\n');

  // 1, 2, 3, & 4: The Math Tests
  print('Addition Test (15.5 + 4.5): ${add(15.5, 4.5)}');
  print('Subtraction Test (20.0 - 8.5): ${subtract(20.0, 8.5)}');
  print('Multiplication Test (6.0 * 7.0): ${multiply(6.0, 7.0)}');
  print('Division Test (50.0 / 4.0): ${divide(50.0, 4.0)}');

  print('\nTesting Division by Zero Guard Clause...');

  // 5: The Division by Zero Test!
  try {
    divide(10.0, 0.0);
    print('FAILURE: Guard clause did not intercept zero divisor.');
  } catch (error) {
    print('SUCCESS: Intercepted expected exception -> Invalid argument(s): Division by zero is not allowed.');
  }

  print('\n========================================');
  print('       ALL ENGINE TESTS COMPLETED');
  print('========================================');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// double modulo(double a, double b) {
//   if (b == 0) {
//     throw ArgumentError('Modulo by zero is not allowed.');
//   }
//
//   return a % b;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// print(modulo(10.0, 3.0)); // 1.0

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 108: The Scientist: Building the Core Mathematical Engine');
  print('============================================================');

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example1_checkYourAnswerSolution();
}
