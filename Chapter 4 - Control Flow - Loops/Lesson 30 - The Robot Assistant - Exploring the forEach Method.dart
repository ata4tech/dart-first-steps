// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 4 — Control Flow: Loops
// Lesson:  Lesson 30: The Robot Assistant: Exploring the `forEach` Method
// Run:     dart run "Chapter 4 - Control Flow - Loops/Lesson 30 - The Robot Assistant - Exploring the forEach Method.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Alien Broadcast
// ----------------------------------------------------------------------------
void example1_recognizeTheAlienBroadcast() {
  String alienText = 'UFO';

  // 1. Call the forEach method
  // 2. Give it our instructions (the callback)
  alienText.runes.forEach((secretCode) {

    // Everything inside these curly braces is part of our instructions
    String letter = String.fromCharCode(secretCode);
    print('Decoded: $letter');
  });
  print('Broadcast decoded!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The Alien Broadcast
// ----------------------------------------------------------------------------
// print('Broadcast decoded!');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 2. `for-in` Is Easier to Read
// ----------------------------------------------------------------------------
// String text = 'UFO';
//
// // Using forEach
// text.runes.forEach((code) {
//   print(String.fromCharCode(code));
// });
//
// // Using for-in
// for (var code in text.runes) {
//   print(String.fromCharCode(code));
//
//   // We can stop the loop whenever we need!
//   // if (code == 70) break;
// }

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Treasure Chest (Accumulators)
// ----------------------------------------------------------------------------
void example2_predictTheTreasureChest() {
  String castleRooms = 'G-E-G-G';

  // 1. Create the treasure chest outside the loop
  int goldFound = 0;

  castleRooms.runes.forEach((secretCode) {
    String item = String.fromCharCode(secretCode);

    // 2. Check the current item
    if (item == 'G') {
      // 3. Add one to the treasure chest
      goldFound++;
    }
  });
  print('Total Gold Collected: $goldFound');
}

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: The Code Modernizer
// ----------------------------------------------------------------------------
void example3_writeModifyTheCode() {
  String healthBoosts = '+++-++';
  int playerHealth = 10; // The Accumulator

  // Using the forEach method
  healthBoosts.runes.forEach((code) {
    String boost = String.fromCharCode(code);
    if (boost == '+') {
      playerHealth += 5; // Add 5 health for every '+'
    }
  });
  print('Final Health: $playerHealth');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): ✍️ Write & Modify: The Code Modernizer
// ----------------------------------------------------------------------------
// Final Health: 35

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 30: The Robot Assistant: Exploring the `forEach` Method');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Alien Broadcast ---');
  example1_recognizeTheAlienBroadcast();

  print('\n--- Example 2: 🧠 Predict: The Treasure Chest (Accumulators) ---');
  example2_predictTheTreasureChest();

  print('\n--- Example 3: ✍️ Write & Modify: The Code Modernizer ---');
  example3_writeModifyTheCode();
}
