// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 7 — Exceptions
// Lesson:  Lesson 49: The Bug Hunter's Guide: Understanding Errors and Exceptions
// Run:     dart run "Chapter 7 - Exceptions/Lesson 49 - The Bug Hunter's Guide - Understanding Errors and Exceptions.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): 👀 Recognize: The Broken Launch Sequence
// ----------------------------------------------------------------------------
// void main() {
//   // Error 1: Incorrect capitalization
//   Print("Initiating launch sequence...");
//
//   // Error 2: Missing semicolon
//   int countdown = 3
//
//   // Error 3: Missing closing brace
//   if (countdown == 3) {
//     print("Engines firing!");
// }

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Farm Calculator
// ----------------------------------------------------------------------------
void example1_predictTheFarmCalculator() {
  int fieldWidth = 5;
  int fieldHeight = 10;

  // Calculate the area of the field
  int totalArea = fieldWidth + fieldHeight;
  print("You need to buy $totalArea seeds.");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Farm Calculator
// ----------------------------------------------------------------------------
// int totalArea = fieldWidth * fieldHeight;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Detective Toolkit
// ----------------------------------------------------------------------------
//      print(fieldWidth);
//      print(fieldHeight);
//      print(totalArea);

// ----------------------------------------------------------------------------
// Example 2: 👀 Recognize: The Impossible Math
// ----------------------------------------------------------------------------
void example2_recognizeTheImpossibleMath() {
  int warpFuel = 1000;
  int totalPassengers = 0;
  print("Calculating fuel per passenger...");

  // Attempting to divide by zero!
  int fuelPerPerson = warpFuel ~/ totalPassengers;

  // This line will not be reached
  print("Each person gets $fuelPerPerson gallons.");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The Impossible Math
// ----------------------------------------------------------------------------
// int fuelPerPerson = warpFuel ~/ totalPassengers;

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: EXPECTED_TOKEN)): Challenge 1: The Grammar Police (Syntax)
// ----------------------------------------------------------------------------
// void main() {
//   print("Analyzing target...")
//   int powerLevel = 9000
//
//   If (powerLevel == 9000) {
//     print("Power level is exactly 9000!");
//   }
// }

// ----------------------------------------------------------------------------
// Example 3: Challenge 2: The Silent Ninja (Logic)
// ----------------------------------------------------------------------------
void example3_challenge2TheSilent() {
  double swordPrice = 100.0;
  double discountPercent = 20.0;

  // Something is wrong with this calculation!
  double finalPrice = swordPrice - discountPercent / 100;
  print("The discounted sword costs: \$$finalPrice");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Challenge 2: The Silent Ninja (Logic)
// ----------------------------------------------------------------------------
// double finalPrice = swordPrice * ((100 - discountPercent) / 100);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 49: The Bug Hunter\'s Guide: Understanding Errors and Exceptions');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Farm Calculator ---');
  example1_predictTheFarmCalculator();

  print('\n--- Example 2: 👀 Recognize: The Impossible Math ---');
  example2_recognizeTheImpossibleMath();

  print('\n--- Example 3: Challenge 2: The Silent Ninja (Logic) ---');
  example3_challenge2TheSilent();
}
