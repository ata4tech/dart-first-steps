// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 3 — Control Flow: Making Decisions
// Lesson:  Lesson 19: The Digital Gatekeeper: Making Decisions with `if`
// Run:     dart run "Chapter 3 - Control Flow - Making Decisions/Lesson 19 - The Digital Gatekeeper - Making Decisions with if.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Blueprint: Building the Gate
// ----------------------------------------------------------------------------
// if (condition) {
//   // Code that runs only if the condition is true
// }
// // This code runs after the if statement.

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Reward Points
// ----------------------------------------------------------------------------
void example1_recognizeTheRewardPoints() {
  bool hasEarnedReward = true;

  print('You check your reward status.');
  // The Decision!
  if (hasEarnedReward) {
    print('Congratulations! You earned 100 reward points! 💰');
  }
  print('You continue using the application.');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The Reward Points
// ----------------------------------------------------------------------------
// bool hasEarnedReward = false;

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): 🚨 Watch Out! `=` vs. `==`
// ----------------------------------------------------------------------------
// if (lives = 0) { // Error!
//   print('Game over!');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 1. Give Boolean Variables Clear Names
// ----------------------------------------------------------------------------
// if (isRaining) {
//   print("Don't forget your umbrella! ☂️");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 2. Always Use Curly Braces `{}`
// ----------------------------------------------------------------------------
// if (isRaining) {
//   print("Don't forget your umbrella! ☂️");
// }

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Mars Rover
// ----------------------------------------------------------------------------
void example2_predictTheMarsRover() {
  int batteryLevel = 15;

  // Check if the battery is dangerously low
  if (batteryLevel <= 20) {
    print('WARNING: Battery low! Returning to solar charging station.');
  }

  // Check if the battery is completely full
  if (batteryLevel == 100) {
    print('Battery is full. Ready for exploration!');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): ✍️ Write & Modify: Asteroid Alert!
// ----------------------------------------------------------------------------
//     int distanceToAsteroid = 50;

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 19: The Digital Gatekeeper: Making Decisions with `if`');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Reward Points ---');
  example1_recognizeTheRewardPoints();

  print('\n--- Example 2: 🧠 Predict: The Mars Rover ---');
  example2_predictTheMarsRover();
}
