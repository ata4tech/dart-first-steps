// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 87: Time Travel: Understanding the Foundations of Asynchronous Programming
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 87 - Time Travel - Understanding the Foundations of Asynchronous Programming.dart"
// ============================================================================

import 'dart:io';

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Frozen Game (`sleep`)
// ----------------------------------------------------------------------------
void example1_recognizeTheFrozenGame() {
  print('🚗 1. Drawing the game screen...');

  // Stop the program for 3 seconds!
  sleep(Duration(seconds: 3));

  print('🚕 2. Playing the background music...');
  print('🚙 3. Checking the player\'s controller...');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): What Is a Future? (The Plastic Buzzer)
// ----------------------------------------------------------------------------
// Future<String> downloadScore() {
//   // The function will provide a String later.
// }

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 87: Time Travel: Understanding the Foundations of Asynchronous Programming');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Frozen Game (`sleep`) ---');
  example1_recognizeTheFrozenGame();
}
