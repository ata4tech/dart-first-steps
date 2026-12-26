// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 4 — Control Flow: Loops
// Lesson:  Lesson 28: Act First, Ask Questions Later: Understanding the `do-while` Loop
// Run:     dart run "Chapter 4 - Control Flow - Loops/Lesson 28 - Act First, Ask Questions Later - Understanding the do-while Loop.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Blueprint: Flipping the Loop Upside Down
// ----------------------------------------------------------------------------
// do {
//   // The code runs first, before the condition is checked.
// } while (condition);

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Free Trial Showdown
// ----------------------------------------------------------------------------
void example1_recognizeTheFreeTrial() {
  int coins = 0;

  // The Strict Guard (while loop)
  while (coins > 0) {
    print('Playing the arcade game! 🕹️');
  }
  print('You are out of coins.');
}

// ----------------------------------------------------------------------------
// Example 2: 👀 Recognize: The Free Trial Showdown
// ----------------------------------------------------------------------------
void example2_recognizeTheFreeTrial() {
  int coins = 0;

  // The Friendly Host (do-while loop)
  do {
    print('Welcome! Enjoy your free trial of the arcade game! 🕹️');
  } while (coins > 0);
  print('Hope you enjoyed the free trial! Insert a coin to play again.');
}

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: The Secret Safe
// ----------------------------------------------------------------------------
void example3_predictTheSecretSafe() {
  int secretPasscode = 777;
  int userGuess = 0;
  int attemptNumber = 1;

  print('Approach the Secret Safe...');
  do {
    // Simulate the user entering different numbers
    if (attemptNumber == 1) {
      userGuess = 123; // First attempt: wrong
    } else if (attemptNumber == 2) {
      userGuess = 999; // Second attempt: wrong
    } else {
      userGuess = 777; // Third attempt: correct!
    }
    print('Attempt #$attemptNumber: The user guessed $userGuess.');
    attemptNumber++; // Move to the next attempt
  } while (userGuess != secretPasscode);
  print('Click! The safe opens! 💎');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Incorrect syntax demonstration): Trap 1: The Missing Semicolon
// ----------------------------------------------------------------------------
// } while (count < 5)

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): Trap 1: The Missing Semicolon
// ----------------------------------------------------------------------------
// } while (count < 5);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Trap 2: The Forgotten Escape Route (Infinite Loop)
// ----------------------------------------------------------------------------
// int count = 1;
// do {
//   print(count);
// } while (count <= 5);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Trap 2: The Forgotten Escape Route (Infinite Loop)
// ----------------------------------------------------------------------------
// int count = 1;
// do {
//   print(count);
//   count++;
// } while (count <= 5);

// ----------------------------------------------------------------------------
// Example 4: ✍️ Write & Modify: The Number Guessing Game
// ----------------------------------------------------------------------------
void example4_writeModifyTheNumber() {
  int targetNumber = 14;
  int currentGuess = 0;
  int guessCount = 0;

  print('I am thinking of a number between 10 and 20...');
  do {
    // Simulate the player's guesses: 12, 13, then 14
    guessCount++;
    currentGuess = 11 + guessCount;

    print('The player guesses: $currentGuess');

    // Give the player a hint
    if (currentGuess < targetNumber) {
      print('Hint: Too low! Aim higher.');
    } else if (currentGuess > targetNumber) {
      print('Hint: Too high! Bring it down.');
    }

  // Repeat while the guess is incorrect
  } while (currentGuess != targetNumber);

  print('🎉 Correct! You found the target in $guessCount guesses!');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 28: Act First, Ask Questions Later: Understanding the `do-while` Loop');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Free Trial Showdown ---');
  example1_recognizeTheFreeTrial();

  print('\n--- Example 2: 👀 Recognize: The Free Trial Showdown ---');
  example2_recognizeTheFreeTrial();

  print('\n--- Example 3: 🧠 Predict: The Secret Safe ---');
  example3_predictTheSecretSafe();

  print('\n--- Example 4: ✍️ Write & Modify: The Number Guessing Game ---');
  example4_writeModifyTheNumber();
}
