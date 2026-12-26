// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 11: The Messenger: Working with Strings in Dart
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 11 - The Messenger - Working with Strings in Dart.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Error demonstration snippet): 👀 Recognize: Matching the Walls
// ----------------------------------------------------------------------------
// // Correct: Single quotes on both sides.
// String name = 'Maya';
//
// // Correct: Double quotes on both sides.
// String greeting = "Hello there!";
//
// // Error: The quotation marks don't match!
// String message = 'Welcome to Dart!";

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional syntax error demonstration (unclosed string)): The Apostrophe Trap
// ----------------------------------------------------------------------------
// String message = 'It's time to code!';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Apostrophe Trap
// ----------------------------------------------------------------------------
// String message = "It's time to code!";

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Multi-Line Strings (Triple Quotes)
// ----------------------------------------------------------------------------
// String welcomeLetter = '''
// Dear Player,
//
// Welcome to Galaxy Quest!
// Your mission is to explore the stars and save the universe.
//
// Good luck!
// ''';
// print(welcomeLetter);

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Invisible Break
// ----------------------------------------------------------------------------
void example1_predictTheInvisibleBreak() {
  String message = 'Level 1: Complete!\nLevel 2: Unlocked!';
  print(message);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Invisible Break
// ----------------------------------------------------------------------------
// String message = 'It\'s time to code!';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): String Interpolation (Using the `$` Symbol)
// ----------------------------------------------------------------------------
// String name = 'Maya';
// int score = 500;

// ----------------------------------------------------------------------------
// Example 2: String Interpolation (Using the `$` Symbol)
// ----------------------------------------------------------------------------
void example2_stringInterpolationUsingThe() {
  String name = 'Maya';
  int score = 500;
  print('Congratulations $name! Your final score is $score points!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): What If the Variable Name Is Followed by More Text?
// ----------------------------------------------------------------------------
// String playerName = 'Maya';
// print('$playerNames');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): What If the Variable Name Is Followed by More Text?
// ----------------------------------------------------------------------------
// String playerName = 'Maya';
// print('${playerName}s');

// ----------------------------------------------------------------------------
// Example 3: Joining Text (Concatenation)
// ----------------------------------------------------------------------------
void example3_joiningTextConcatenation() {
  String firstName = 'Nova';
  String lastName = 'Star';

  // Join the first name, a space, and the last name.
  String fullName = firstName + ' ' + lastName;
  print(fullName);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Joining Text (Concatenation)
// ----------------------------------------------------------------------------
// String fullName = firstName + lastName;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Joining Text (Concatenation)
// ----------------------------------------------------------------------------
// String fullName = '$firstName $lastName';

// ----------------------------------------------------------------------------
// Example 4: ✍️ Write & Modify: The Hero's Introduction
// ----------------------------------------------------------------------------
void example4_writeModifyTheHero() {
    // 1. The hero's information.
    String heroName = 'Zane';
    String hometown = 'Neon City';
    int level = 5;
    String weapon = 'Plasma Blade';

    // 2. Create a multi-line introduction.
    String introMessage = '''
  *********************************
      HERO DATABASE INITIATED
  *********************************
  Welcome, $heroName of $hometown!
  You are currently Level $level.
  Your equipped weapon is: $weapon.
  ''';

    // 3. Display the introduction.
    print(introMessage);

    // 4. The hero levels up!
    print('\n--- MISSION ACCOMPLISHED ---');

    level = 6;
    weapon = 'Laser Cannon';

    // 5. Create a new message using concatenation.
    String levelUpMessage = 'LEVEL UP!\n' + heroName +
        ' is now Level $level!';
    print(levelUpMessage);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Notice How Everything Works Together
// ----------------------------------------------------------------------------
// String levelUpMessage = 'LEVEL UP!\n' + heroName +
//     ' is now Level $level!';

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 11: The Messenger: Working with Strings in Dart');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Invisible Break ---');
  example1_predictTheInvisibleBreak();

  print('\n--- Example 2: String Interpolation (Using the `\$` Symbol) ---');
  example2_stringInterpolationUsingThe();

  print('\n--- Example 3: Joining Text (Concatenation) ---');
  example3_joiningTextConcatenation();

  print('\n--- Example 4: ✍️ Write & Modify: The Hero\'s Introduction ---');
  example4_writeModifyTheHero();
}
