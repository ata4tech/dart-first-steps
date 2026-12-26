// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 15 — Project : Building a Smart Calculator
// Lesson:  Lesson 107: The Architecture Plan: Planning and Designing Your Smart Calculator
// Run:     dart run "Chapter 15 - Project - Building a Smart Calculator/Lesson 107 - The Architecture Plan - Planning and Designing Your Smart Calculator.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: Building the Scaffold
// ----------------------------------------------------------------------------
// // bin/calculator.dart
//
// // TODO 1: Create a function named 'add'.
// // It should accept two double parameters (a and b)
// // and return their sum as a double.
// double add(double a, double b) {
//
// }
//
// void main() {
//   print("====================================");
//   print("   SMART CALCULATOR INITIALIZED");
//   print("====================================\n");
//
//   // TODO 2: Call the 'add' function with 5.5 and 4.5.
//   // Store the result in a double variable named 'testResult'.
//
//
//   // TODO 3: Print the following message:
//   // System Diagnostic: 5.5 + 4.5 = $testResult
//
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
double add(double a, double b) {
  return a + b;
}

void example1_checkYourAnswerSolution() {
  print("====================================");
  print("   SMART CALCULATOR INITIALIZED");
  print("====================================\n");

  double testResult = add(5.5, 4.5);

  print("System Diagnostic: 5.5 + 4.5 = $testResult");
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 107: The Architecture Plan: Planning and Designing Your Smart Calculator');
  print('============================================================');

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example1_checkYourAnswerSolution();
}
