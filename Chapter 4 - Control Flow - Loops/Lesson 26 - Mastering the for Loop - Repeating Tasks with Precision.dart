// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 4 — Control Flow: Loops
// Lesson:  Lesson 26: Mastering the `for` Loop: Repeating Tasks with Precision
// Run:     dart run "Chapter 4 - Control Flow - Loops/Lesson 26 - Mastering the for Loop - Repeating Tasks with Precision.dart"
// ============================================================================

import 'dart:io';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Blueprint of a `for` Loop
// ----------------------------------------------------------------------------
// for (Start Line; The Goal; The Counter) {
//   // The Action (This code repeats!)
// }

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Counting Robot
// ----------------------------------------------------------------------------
void example1_recognizeTheCountingRobot() {
  for (int i = 1; i <= 3; i++) {
    print('Robot count: $i 🤖');
  }
  print('Counting finished!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The Counting Robot
// ----------------------------------------------------------------------------
// print('Counting finished!');

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Asteroid Miner
// ----------------------------------------------------------------------------
void example2_predictTheAsteroidMiner() {
  for (int i = 1; i <= 5; i++) {

    if (i == 4) {
      print('Asteroid $i has GOLD! Firing mining laser! ⚡💎');
    } else {
      print('Asteroid $i is just space rock. Flying past. 🚀');
    }
  }
}

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: Blast Off!
// ----------------------------------------------------------------------------
void example3_writeModifyBlastOff() {
  // Start at 5, continue while i > 0, and subtract 1 each time.
  for (int i = 5; i > 0; i--) {
    print('T-minus $i seconds...');
  }
  print('BLAST OFF! 🚀');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it (The Frog Jump)
// ----------------------------------------------------------------------------
// for (int i = 0; i <= 10; i += 2) {
//   print(i);
// }

// ----------------------------------------------------------------------------
// Example 4: 1. `break` (The Emergency Exit)
// ----------------------------------------------------------------------------
void example4_part1breaktheemergency() {
  int chestWithKey = 3;
  for (int i = 1; i <= 10; i++) {
    print('Opening chest $i...');
    if (i == chestWithKey) {
      print('Found the key! Stopping the search! 🗝️');
      break;
    }
  }
}

// ----------------------------------------------------------------------------
// Example 5: 2. `continue` (The Skip Turn Button)
// ----------------------------------------------------------------------------
void example5_part2continuetheskip() {
  for (int i = 1; i <= 5; i++) {
    if (i == 3) {
      print('Apple $i is poison! Skipping it! ☠️');
      continue;
    }
    print('Ate apple $i. Yummy! 🍏');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: EXPECTED_TOKEN)): Scanning Strings: The Secret Decoder
// ----------------------------------------------------------------------------
// void main() {
//   String secretWord = 'banana';
//   int aCount = 0;
//
//   // Check every character in the word
//   for (int i = 0; i < secretWord.length; i++) {
//     // Get the character at the current position
//     String currentLetter = secretWord[i];
//     if (currentLetter == 'a') {
//       aCount++; // We found an 'a', so increase the counter.
//     }
//   }
//   print('We found the letter 'a' $aCount times!');
// }

// ----------------------------------------------------------------------------
// Example 6: Loops Inside Loops: Drawing Grids
// ----------------------------------------------------------------------------
void example6_loopsInsideLoopsDrawing() {
  // Outer Loop: Creates 3 rows
  for (int row = 1; row <= 3; row++) {
    // Inner Loop: Prints 3 sunflowers in each row
    for (int col = 1; col <= 3; col++) {
      stdout.write('🌻 ');
    }
    // Move to the next line after finishing a row
    print('');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 1. The "Off-By-One" Error
// ----------------------------------------------------------------------------
// for (int i = 0; i < word.length; i++)

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 1. The "Off-By-One" Error
// ----------------------------------------------------------------------------
// for (int i = 0; i <= word.length; i++)

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 2. The Infinite Loop
// ----------------------------------------------------------------------------
// for (int i = 1; i <= 5; i--) {
//   print(i);
// }

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 26: Mastering the `for` Loop: Repeating Tasks with Precision');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Counting Robot ---');
  example1_recognizeTheCountingRobot();

  print('\n--- Example 2: 🧠 Predict: The Asteroid Miner ---');
  example2_predictTheAsteroidMiner();

  print('\n--- Example 3: ✍️ Write & Modify: Blast Off! ---');
  example3_writeModifyBlastOff();

  print('\n--- Example 4: 1. `break` (The Emergency Exit) ---');
  example4_part1breaktheemergency();

  print('\n--- Example 5: 2. `continue` (The Skip Turn Button) ---');
  example5_part2continuetheskip();

  print('\n--- Example 6: Loops Inside Loops: Drawing Grids ---');
  example6_loopsInsideLoopsDrawing();
}
