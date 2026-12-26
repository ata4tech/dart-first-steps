// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 13 — Precision Error Engineering: Custom Exceptions, Propagation, and Beyond
// Lesson:  Lesson 81: The Data Bundle: Understanding Records in Dart
// Run:     dart run "Chapter 13 - Precision Error Engineering - Custom Exceptions, Propagation, and Beyond/Lesson 81 - The Data Bundle - Understanding Records in Dart.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: The Problem: The "One Item Only" Rule
// ----------------------------------------------------------------------------
// Function 1: Returns the winner's name
String getWinnerName() {
  return 'Arthur';
}

// Function 2: Returns the amount of gold
int getLootAmount() {
  return 150;
}

void example1_theProblemTheOne() {
  String winner = getWinnerName();
  int gold = getLootAmount();
  print('The winner is $winner with $gold coins.');
}

// ----------------------------------------------------------------------------
// Example 2: 👀 Recognize: The Positional Record
// ----------------------------------------------------------------------------
// 1. Tell Dart that the function returns a Record
// containing a String and an int.
(String, int) calculateBattleResult() {

  // Imagine that we perform the battle calculations here.
  String champion = 'Arthur';
  int coinsLooted = 150;

  // 2. Pack both values into one Record and return it.
  return (champion, coinsLooted);
}

void example2_recognizeThePositionalRecord() {
  // 3. Receive the Record in a single variable.
  var battleData = calculateBattleResult();

  // 4. Access the values using their positions.
  print('The winner is ${battleData.$1} with ${battleData.$2} gold coins.');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The Positional Record
// ----------------------------------------------------------------------------
// (String, int)

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The Positional Record
// ----------------------------------------------------------------------------
// return (champion, coinsLooted);

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: Giving Names to the Pockets
// ----------------------------------------------------------------------------
// The curly braces indicate that this is a Named Record.
({String heroName, int healthPoints}) scanPlayer() {

  // Return a Record using the same names.
  return (heroName: 'Merlin', healthPoints: 85);
}

void example3_predictGivingNamesTo() {
  var scannerResult = scanPlayer();

  // Access the values using their names.
  print(
    'Alert! ${scannerResult.heroName} has dropped to '
    '${scannerResult.healthPoints} HP!',
  );
}

// ----------------------------------------------------------------------------
// Example 4: Unpacking the Backpack (Destructuring)
// ----------------------------------------------------------------------------
(String, int) getHighscore() {
  return ('Lara', 9999);
}

void example4_unpackingTheBackpackDestructuring() {
  // Unpack the Record directly into two variables.
  var (playerName, playerScore) = getHighscore();

  // Use the variables normally.
  print('New Highscore! $playerName scored $playerScore points!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Unpacking the Backpack (Destructuring)
// ----------------------------------------------------------------------------
// var (playerName, playerScore) = getHighscore();

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Deep Space Probe
// ----------------------------------------------------------------------------
// // TODO 1: Set the return type to a Record containing:
// // double, String, and bool.
// scanPlanet() {
//   // The probe collects its data...
//   double temp = -45.5;
//   String gas = 'Nitrogen';
//   bool isSafe = false;
//
//   // TODO 2: Pack the three values into a Record and return it.
//   return;
// }
// void main() {
//   print('=== INCOMING PLANET SCAN ===');
//
//   // TODO 3: Use Destructuring to unpack the Record
//   // into planetTemp, planetGas, and planetSafety.
//
//   // TODO 4: Print the three variables.
//   print('Surface Temperature: ');
//   print('Atmosphere Composition: ');
//   print('Habitable: ');
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
// 1. The Record return type
(double, String, bool) scanPlanet() {
  double temp = -45.5;
  String gas = 'Nitrogen';
  bool isSafe = false;

  // 2. Pack the three values into a Record.
  return (temp, gas, isSafe);
}

void example5_checkYourAnswerSolution() {
  print('=== INCOMING PLANET SCAN ===');

  // 3. Unpack the Record into three variables.
  var (planetTemp, planetGas, planetSafety) = scanPlanet();

  // 4. Use the variables normally.
  print('Surface Temperature: $planetTemp °C');
  print('Atmosphere Composition: $planetGas');
  print('Habitable: $planetSafety');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// ({double t, String g, bool safe})

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// return (t: temp, g: gas, safe: isSafe);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// var (:t, :g, :safe) = scanPlanet();

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 81: The Data Bundle: Understanding Records in Dart');
  print('============================================================');

  print('\n--- Example 1: The Problem: The "One Item Only" Rule ---');
  example1_theProblemTheOne();

  print('\n--- Example 2: 👀 Recognize: The Positional Record ---');
  example2_recognizeThePositionalRecord();

  print('\n--- Example 3: 🧠 Predict: Giving Names to the Pockets ---');
  example3_predictGivingNamesTo();

  print('\n--- Example 4: Unpacking the Backpack (Destructuring) ---');
  example4_unpackingTheBackpackDestructuring();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example5_checkYourAnswerSolution();
}
