// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 17: The Shape-Shifters: Understanding `num` and `dynamic`
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 17 - The Shape-Shifters - Understanding num and dynamic.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: Level 1 Flexibility: Working with `num`
// ----------------------------------------------------------------------------
void example1_level1FlexibilityWorking() {
  // 1. Start with a whole number
  num roverDistance = 5;
  print('Morning distance: $roverDistance meters');

  // 2. Assign a decimal number
  roverDistance = 5.5;
  print('Afternoon distance: $roverDistance meters');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: INVALID_ASSIGNMENT)): `num` Still Has Rules
// ----------------------------------------------------------------------------
// void main() {
//   num alienCount = 10;
//   alienCount = 10.5;  // Valid: a decimal number
//   alienCount = 'Ten'; // Error: text is not a number
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Math Test
// ----------------------------------------------------------------------------
// int playerLives = 3;
// playerLives = 3.5;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Math Test
// ----------------------------------------------------------------------------
// num juiceVolume = 4;
// juiceVolume = 4.25;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Not Use `num` for Every Number?
// ----------------------------------------------------------------------------
// num totalPlayers = 4;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Not Use `num` for Every Number?
// ----------------------------------------------------------------------------
// int totalPlayers = 4;

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Mad Scientist Laboratory
// ----------------------------------------------------------------------------
void example2_writeModifyTheMad() {
  // 1. Choose the right type for each variable
  int daysInLab = 1;
  double labTemperature = 72.5;
  num blobWeight = 10;

  // 2. Print the morning report
  print('--- MORNING LAB REPORT ---');
  print('Day: $daysInLab');
  print('Temperature: $labTemperature degrees');
  print('Blob Weight: $blobWeight pounds');

  // 3. Feeding time!
  print('\n[ALERT: FEEDING TIME]');
  blobWeight = blobWeight + 3.75;

  // 4. Print the evening report
  print('\n--- EVENING LAB REPORT ---');
  print('The Blob has grown!');
  print('New Blob Weight: $blobWeight pounds');
}

// ----------------------------------------------------------------------------
// Example 3: 👀 Recognize: Creating a Shape-Shifting Variable
// ----------------------------------------------------------------------------
void example3_recognizeCreatingAShape() {
  // 1. The alien starts with a name
  dynamic spaceAlien = 'Commander Bob';
  print('The alien looks like: $spaceAlien');

  // 2. The alien changes into a security code
  spaceAlien = 8675309;
  print('Now the alien has a number: $spaceAlien');

  // 3. The alien changes into a true-or-false status
  spaceAlien = true;
  print('Did the alien escape? $spaceAlien');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: What If We Used `var`?
// ----------------------------------------------------------------------------
// var spaceAlien = 'Commander Bob';

// ----------------------------------------------------------------------------
// Example 4: The Risk: When the Safety Checks Are Missing
// ----------------------------------------------------------------------------
void example4_theRiskWhenThe() {
  dynamic myPet = 10;
  myPet.barkLikeADog();
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 17: The Shape-Shifters: Understanding `num` and `dynamic`');
  print('============================================================');

  print('\n--- Example 1: Level 1 Flexibility: Working with `num` ---');
  example1_level1FlexibilityWorking();

  print('\n--- Example 2: ✍️ Write & Modify: The Mad Scientist Laboratory ---');
  example2_writeModifyTheMad();

  print('\n--- Example 3: 👀 Recognize: Creating a Shape-Shifting Variable ---');
  example3_recognizeCreatingAShape();

  print('\n--- Example 4: The Risk: When the Safety Checks Are Missing ---');
  example4_theRiskWhenThe();
}
