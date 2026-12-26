// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 6: Understanding Type Inference
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 6 - Understanding Type Inference.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lesson 6: Understanding Type Inference
// ----------------------------------------------------------------------------
// var score = 100;
// var playerName = 'Captain Zog';
// var rocketSpeed = 850.5;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): What Does `var` Actually Do?
// ----------------------------------------------------------------------------
// var ball = 'Soccer Ball';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: Type Inference in Action
// ----------------------------------------------------------------------------
// String name = 'Zorp';
// var alienName = 'Zorp';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: Type Inference in Action
// ----------------------------------------------------------------------------
// var score = 100;       // Dart infers int
// var price = 19.99;     // Dart infers double

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Invisible Shield: Type Safety
// ----------------------------------------------------------------------------
// var score = 100;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Invisible Shield: Type Safety
// ----------------------------------------------------------------------------
// score = 200; 

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Invisible Shield: Type Safety
// ----------------------------------------------------------------------------
// score = 'winner'; 

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: INVALID_ASSIGNMENT)): 🧠 Predict: The Crash
// ----------------------------------------------------------------------------
// void main() {
//   var speed = 50.5;
//   speed = 100.0;
//   speed = 0.0;
//   speed = 'Light Speed'; 
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Crash
// ----------------------------------------------------------------------------
// speed = 'Light Speed';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Is Type Safety Helpful?
// ----------------------------------------------------------------------------
// var playerHealth = 100;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Is Type Safety Helpful?
// ----------------------------------------------------------------------------
// playerHealth = 'Dead';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Is Type Safety Helpful?
// ----------------------------------------------------------------------------
// playerHealth - 10

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): When Should You Use `var`?
// ----------------------------------------------------------------------------
// var name = 'Maya';
// var age = 13;
// var height = 1.58;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): When Should You Use `var`?
// ----------------------------------------------------------------------------
// var mysteryBox;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): When Should You Use `var`?
// ----------------------------------------------------------------------------
// int mysteryBox;

// ----------------------------------------------------------------------------
// Example 1: ✍️ Write & Modify: Testing the Invisible Shield
// ----------------------------------------------------------------------------
void example1_writeModifyTestingThe() {
  // 1. Create a character profile using ONLY var!
  var heroName = 'Bolt';
  var powerLevel = 9000;
  var jumpHeight = 15.5;

  // 2. Print the profile
  print('--- HERO STATUS ---');
  print('Name: $heroName');
  print('Power: $powerLevel');
  print('Jump: $jumpHeight meters');

  // 3. Update the stats legally!
  powerLevel = 9500;
  print('\nLevel Up! New Power: $powerLevel');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Test the Type Safety Shield! 🚨
// ----------------------------------------------------------------------------
// powerLevel = 'Maximum Power';

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 6: Understanding Type Inference');
  print('============================================================');

  print('\n--- Example 1: ✍️ Write & Modify: Testing the Invisible Shield ---');
  example1_writeModifyTestingThe();
}
