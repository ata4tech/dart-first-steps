// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 5: Memory Boxes: Understanding Variables in Dart
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 5 - Memory Boxes (Understanding Variables in Dart).dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: Why Use Variables?
// ----------------------------------------------------------------------------
void example1_whyUseVariables() {
  print('Captain Zog is ready for takeoff.');
  print('Captain Zog has 3 lasers left.');
  print('Captain Zog is flying to Mars.');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Anatomy of a Variable
// ----------------------------------------------------------------------------
// String pilotName = 'Captain Zog';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Choosing a Good Name
// ----------------------------------------------------------------------------
// int x = 15;
// int playerAge = 15;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Two Useful Programming Words
// ----------------------------------------------------------------------------
// int shields = 100;

// ----------------------------------------------------------------------------
// Example 2: Changing a Variable (Reassignment)
// ----------------------------------------------------------------------------
void example2_changingAVariableReassignment() {
  int shields = 100;
  print(shields); // Prints 100

  shields = 50;
  print(shields); // Prints 50
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Putting Variables Inside Text
// ----------------------------------------------------------------------------
// print('The shields are at 100');

// ----------------------------------------------------------------------------
// Example 3: Putting Variables Inside Text
// ----------------------------------------------------------------------------
void example3_puttingVariablesInsideText() {
  String hero = 'Zelda';
  int hearts = 3;
  print('$hero currently has $hearts hearts left.');
}

// ----------------------------------------------------------------------------
// Example 4: ✍️ Write & Modify: Your Character Profile
// ----------------------------------------------------------------------------
void example4_writeModifyYourCharacter() {
  // 1. Create variables and give them their first values
  String characterName = 'Glitch';
  int level = 5;
  double speed = 12.5;

  // 2. Display the starting profile
  print('--- Character Profile ---');
  print('Name: $characterName');
  print('Level: $level');
  print('Speed: $speed mph');

  // 3. The character levels up!
  print('\n🌟 LEVEL UP! 🌟\n');
  level = 6;
  speed = 15.0;

  // 4. Display the updated profile
  print('$characterName reached Level $level!');
  print('New Speed: $speed mph');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 5: Memory Boxes: Understanding Variables in Dart');
  print('============================================================');

  print('\n--- Example 1: Why Use Variables? ---');
  example1_whyUseVariables();

  print('\n--- Example 2: Changing a Variable (Reassignment) ---');
  example2_changingAVariableReassignment();

  print('\n--- Example 3: Putting Variables Inside Text ---');
  example3_puttingVariablesInsideText();

  print('\n--- Example 4: ✍️ Write & Modify: Your Character Profile ---');
  example4_writeModifyYourCharacter();
}
