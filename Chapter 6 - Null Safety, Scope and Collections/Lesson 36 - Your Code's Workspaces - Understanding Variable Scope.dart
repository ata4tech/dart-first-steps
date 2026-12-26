// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 36: Your Code's Workspaces: Understanding Variable Scope
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 36 - Your Code's Workspaces - Understanding Variable Scope.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Space Station
// ----------------------------------------------------------------------------
// LEVEL 1: The Sky (Top-Level Scope)
String stationName = 'Alpha Centauri';

void printWelcome() {
  print('Welcome to $stationName!');
}

void printWarning() {
  print('Warning: Meteor shower approaching $stationName!');
}

void example1_recognizeTheSpaceStation() {
  printWelcome();
  printWarning();
}

// ----------------------------------------------------------------------------
// Example 2: Level 2: The Office (Function Scope)
// ----------------------------------------------------------------------------
void displayTaskDetails() {
  // LEVEL 2: Function Scope
  int taskCount = 5;
  print('I have $taskCount tasks to complete.');
}

void example2_level2TheOffice() {
  displayTaskDetails();

  // ERROR: main() cannot access taskCount!
  // print('I have $taskCount tasks to complete.');
}

// ----------------------------------------------------------------------------
// Example 3: Level 3: The Room (Block Scope)
// ----------------------------------------------------------------------------
void example3_level3TheRoom() {
  int playerLevel = 10;

  if (playerLevel > 5) {
    // LEVEL 3: Block Scope (The Room)
    String bonusItem = 'Gold Medal 🥇';

    print('You unlocked the $bonusItem!');
  }
  // ERROR: bonusItem is outside its scope!
  // print('Equipping my $bonusItem');
}

// ----------------------------------------------------------------------------
// Example 4: 🧠 Predict: The One-Way Window Rule
// ----------------------------------------------------------------------------
String weather = 'Sunny ☀️';

void example4_predictTheOneWay() {
  int temperature = 75; // Level 2: Function Scope

  if (temperature > 70) {
    String clothing = 'T-Shirt 👕'; // Level 3: Block Scope

    print('The weather is $weather.');
    print('It is $temperature degrees.');
    print('I will wear a $clothing.');
  }
}

// ----------------------------------------------------------------------------
// Example 5: The Shadow Trap: Variable Name Collisions
// ----------------------------------------------------------------------------
void example5_theShadowTrapVariable() {
  int points = 100; // Outer variable

  if (true) {
    int points = 5; // Inner variable
    print('Inside the block: $points');
  }
  print('Outside the block: $points');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Shadow Trap: Variable Name Collisions
// ----------------------------------------------------------------------------
// Inside the block: 5
// Outside the block: 100

// ----------------------------------------------------------------------------
// Example 6: ✍️ Write & Modify: The Trapped Variable Mistake
// ----------------------------------------------------------------------------
void example6_writeModifyTheTrapped() {
  int playerScore = 85;

  // Check the score and award a medal
  if (playerScore > 80) {
    String medal = 'Gold 🥇';
  }
  // ERROR: medal was created inside the if block!
  // print('Congratulations! You won $medal');
}

// ----------------------------------------------------------------------------
// Example 7: Step 1: Fix It!
// ----------------------------------------------------------------------------
void example7_step1FixIt() {
  int playerScore = 85;

  // 1. Create the variable outside the if block
  String medal = 'None';

  if (playerScore > 80) {
    // 2. Update the existing variable
    medal = 'Gold 🥇';
  }
  // 3. Now we can access medal here!
  print('Congratulations! You won $medal');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 36: Your Code\'s Workspaces: Understanding Variable Scope');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Space Station ---');
  example1_recognizeTheSpaceStation();

  print('\n--- Example 2: Level 2: The Office (Function Scope) ---');
  example2_level2TheOffice();

  print('\n--- Example 3: Level 3: The Room (Block Scope) ---');
  example3_level3TheRoom();

  print('\n--- Example 4: 🧠 Predict: The One-Way Window Rule ---');
  example4_predictTheOneWay();

  print('\n--- Example 5: The Shadow Trap: Variable Name Collisions ---');
  example5_theShadowTrapVariable();

  print('\n--- Example 6: ✍️ Write & Modify: The Trapped Variable Mistake ---');
  example6_writeModifyTheTrapped();

  print('\n--- Example 7: Step 1: Fix It! ---');
  example7_step1FixIt();
}
