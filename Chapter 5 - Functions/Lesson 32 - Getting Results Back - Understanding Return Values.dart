// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 5 — Functions
// Lesson:  Lesson 32: Getting Results Back: Understanding Return Values
// Run:     dart run "Chapter 5 - Functions/Lesson 32 - Getting Results Back - Understanding Return Values.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Understanding Return Types
// ----------------------------------------------------------------------------
// 1. This function promises to return an int
int calculateAlienGold() {
  int chest1 = 50;
  int chest2 = 20;
  int totalGold = chest1 + chest2;

  // 2. Send the calculated result back
  return totalGold;
}

void example1_recognizeUnderstandingReturnTypes() {
  print('Scanning for gold...');

  // 3. Receive the returned value and store it
  int myLoot = calculateAlienGold();

  // 4. Now we can use the returned value
  print('You collected $myLoot gold coins! 🪙');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Understanding Variable Scope: Why Returning Matters
// ----------------------------------------------------------------------------
// int chest1 = 50;
// int chest2 = 20;
// int totalGold = chest1 + chest2;

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: Choosing the Game Over Message
// ----------------------------------------------------------------------------
// This function promises to return a String
String getGameMessage() {
  int playerScore = 120;

  // The function can return different messages
  if (playerScore >= 100) {
    return 'Congratulations! You won the level! 🎉';
  } else {
    return 'Not quite! Try again! 🎮';
  }
}

void example2_predictChoosingTheGame() {
  // Receive the returned message
  String gameMessage = getGameMessage();

  if (gameMessage.contains('Congratulations')) {
    print('Show the victory screen! 🏆');
  } else {
    print('Show the retry screen! 🔄');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: Choosing the Game Over Message
// ----------------------------------------------------------------------------
// getGameMessage();

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: The Force Field Calculator
// ----------------------------------------------------------------------------
// This function promises to return a double
double calculateForceField() {
  double radius = 5.0;
  double pi = 3.14;

  // Calculate the area of a circle
  double area = pi * radius * radius;

  // Return the calculated area
  return area;
}

void example3_writeModifyTheForce() {
  print('Booting up defense systems...');

  // Receive the returned result
  double shieldSize = calculateForceField();

  print('The Force Field area is: $shieldSize square meters. 🛡️');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// double upgradedShield = shieldSize + 100.5;

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 32: Getting Results Back: Understanding Return Values');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Understanding Return Types ---');
  example1_recognizeUnderstandingReturnTypes();

  print('\n--- Example 2: 🧠 Predict: Choosing the Game Over Message ---');
  example2_predictChoosingTheGame();

  print('\n--- Example 3: ✍️ Write & Modify: The Force Field Calculator ---');
  example3_writeModifyTheForce();
}
