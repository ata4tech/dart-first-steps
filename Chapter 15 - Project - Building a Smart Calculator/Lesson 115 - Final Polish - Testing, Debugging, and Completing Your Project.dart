// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 15 — Project : Building a Smart Calculator
// Lesson:  Lesson 115: The Final Polish: Testing, Debugging, and Completing Your Project
// Run:     dart run "Chapter 15 - Project - Building a Smart Calculator/Lesson 115 - Final Polish - Testing, Debugging, and Completing Your Project.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: Technique 1: Diagnostic Logging (Breadcrumbs)
// ----------------------------------------------------------------------------
double subtract(double a, double b) {
  // Print the values received by the function
  print('[DEBUG] Subtract called with: a=$a, b=$b');

  return a - b;
}

void example1_technique1DiagnosticLogging() {
  print('Result of subtract(10.0, 10.0): ${subtract(10.0, 10.0)}');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 115: The Final Polish: Testing, Debugging, and Completing Your Project');
  print('============================================================');

  print('\n--- Example 1: Technique 1: Diagnostic Logging (Breadcrumbs) ---');
  example1_technique1DiagnosticLogging();
}
