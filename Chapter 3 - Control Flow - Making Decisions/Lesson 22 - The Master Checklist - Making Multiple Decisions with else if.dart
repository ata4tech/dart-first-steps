// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 3 — Control Flow: Making Decisions
// Lesson:  Lesson 22: The Master Checklist: Making Multiple Decisions with `else if`
// Run:     dart run "Chapter 3 - Control Flow - Making Decisions/Lesson 22 - The Master Checklist - Making Multiple Decisions with else if.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: The Superhero Ranker
// ----------------------------------------------------------------------------
void example1_theSuperheroRanker() {
  int heroPoints = 850;

  if (heroPoints >= 1000) {
    print('Rank: Gold Avenger 🥇');
  } else if (heroPoints >= 500) {
    print('Rank: Silver Defender 🥈');
  } else if (heroPoints >= 100) {
    print('Rank: Bronze Sidekick 🥉');
  } else {
    print('Rank: Rookie in Training 🦸');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Golden Rule: The Waterfall Effect
// ----------------------------------------------------------------------------
// heroPoints >= 100

// ----------------------------------------------------------------------------
// Example 2: The Smart Traffic Light
// ----------------------------------------------------------------------------
void example2_theSmartTrafficLight() {
  String lightColor = 'Yellow';

  if (lightColor == 'Red') {
    print('Applying the brakes! STOP! 🛑');
  } else if (lightColor == 'Yellow') {
    print('Slowing down! Prepare to stop. ⚠️');
  } else if (lightColor == 'Green') {
    print('Road is clear! GO! 🟢');
  } else {
    print('Error: Unknown traffic light color! 🚨');
  }
}

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: The Robot Chef
// ----------------------------------------------------------------------------
void example3_writeModifyTheRobot() {
  int hour = 9; // 9:00 AM

  if (hour < 11) {
    print('Chef says: Cooking up some pancakes for Breakfast! 🥞');
  } else if (hour < 16) {
    print('Chef says: Grilling a sandwich for Lunch! 🥪');
  } else {
    print('Chef says: Roasting vegetables for Dinner! 🥗');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Change the time
// ----------------------------------------------------------------------------
// int hour = 9;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Change the time
// ----------------------------------------------------------------------------
// int hour = 14;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 3: Add a New Choice!
// ----------------------------------------------------------------------------
//     } else if (hour < 21) {
//       print('Chef says: Roasting vegetables for Dinner!');

// ----------------------------------------------------------------------------
// Example 4: Step 3: Add a New Choice!
// ----------------------------------------------------------------------------
void example4_step3AddA() {
  int hour = 9; // Change this value to test different times

  if (hour < 11) {
    print('Chef says: Cooking up some pancakes for Breakfast!');
  } else if (hour < 16) {
    print('Chef says: Grilling a sandwich for Lunch!');
  } else if (hour < 21) {
    print('Chef says: Roasting vegetables for Dinner!');
  } else {
    print('Chef says: Popping popcorn for Movie Night!');
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 22: The Master Checklist: Making Multiple Decisions with `else if`');
  print('============================================================');

  print('\n--- Example 1: The Superhero Ranker ---');
  example1_theSuperheroRanker();

  print('\n--- Example 2: The Smart Traffic Light ---');
  example2_theSmartTrafficLight();

  print('\n--- Example 3: ✍️ Write & Modify: The Robot Chef ---');
  example3_writeModifyTheRobot();

  print('\n--- Example 4: Step 3: Add a New Choice! ---');
  example4_step3AddA();
}
