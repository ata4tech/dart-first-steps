// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 7 — Exceptions
// Lesson:  Lesson 51: Targeted Error Catching: Handling Specific Exceptions
// Run:     dart run "Chapter 7 - Exceptions/Lesson 51 - Targeted Error Catching - Handling Specific Exceptions.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The `on` Keyword (The Smart Net)
// ----------------------------------------------------------------------------
// try {
//   // Try to perform an operation that might cause an error.
//
// } on FormatException {
//   // Handle formatting errors.
//
// } on RangeError {
//   // Handle range errors.
//
// } catch (e) {
//   // Catch any other errors we haven't handled above.
// }

// ----------------------------------------------------------------------------
// Example 1: 1. RangeError (The Invalid Index)
// ----------------------------------------------------------------------------
void example1_part1rangeerrortheinvalid() {
  List<String> planets = ["Mercury", "Venus", "Earth"];

  try {
    print(planets[5]); // Error: Index 5 does not exist.

  } on RangeError {
    print("❌ Navigation Error: That planet does not exist.");
    print("💡 Valid indexes are 0 to ${planets.length - 1}.");
  }
}

// ----------------------------------------------------------------------------
// Example 2: 2. `FormatException` (The Wrong Language)
// ----------------------------------------------------------------------------
void example2_part2formatexceptionthewrong() {
  try {
    int secretCode = int.parse("Password123");

  } on FormatException {
    print("❌ Keypad Error: Invalid input.");
    print("💡 Please enter digits only (0-9).");
  }
}

// ----------------------------------------------------------------------------
// Example 3: 3. `ArgumentError` (Breaking the Rules)
// ----------------------------------------------------------------------------
// A function that checks the requested spaceship speed.
void setSpaceshipSpeed(int speed) {
  if (speed < 0) {
    throw ArgumentError("Speed cannot be negative!");
  }

  print("Accelerating to speed $speed...");
}

void example3_part3argumenterrorbreakingthe() {
  try {
    setSpaceshipSpeed(-500);
  } on ArgumentError {
    print("❌ Engine Error: Invalid speed requested.");
  }
}

// ----------------------------------------------------------------------------
// Example 4: Combining `on` and `catch`: The Best of Both Worlds
// ----------------------------------------------------------------------------
void example4_combiningOnAndCatch() {
  try {
    int score = int.parse("Hundred");
  } on FormatException catch (e) {
    // A friendly message for the user
    print("Please enter a number instead of a word!");

    // The technical details for the developer
    print("Developer Notes: $e");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Combining `on` and `catch`: The Best of Both Worlds
// ----------------------------------------------------------------------------
// on FormatException catch (e)

// ----------------------------------------------------------------------------
// Example 5: 🧠 Predict: The Stacking Order Trap
// ----------------------------------------------------------------------------
void example5_predictTheStackingOrder() {
  try {
    int cookies = int.parse("Five");
  } catch (e) {
    print("GIANT NET: Something went wrong.");

  } on FormatException {
    print("SMART NET: Please use digits instead of letters.");
  }
}

// ----------------------------------------------------------------------------
// Example 6: 🧠 Predict: The Stacking Order Trap
// ----------------------------------------------------------------------------
void example6_predictTheStackingOrder() {
  try {
    int cookies = int.parse("Five");
  } on FormatException {
    print("SMART NET: Please use digits instead of letters.");
  } catch (e) {
    print("GIANT NET: Something went wrong.");
  }
}

// ----------------------------------------------------------------------------
// Example 7: ✍️ Write & Modify: The Safe Division Calculator
// ----------------------------------------------------------------------------
// A function that divides distance by speed.
double safeDivide(String distanceText, String speedText) {

  // 1. Convert the text into decimal numbers.
  // Invalid text will cause a FormatException.
  double distance = double.parse(distanceText);
  double speed = double.parse(speedText);

  // 2. Check that the speed is not zero.
  if (speed == 0) {
    throw ArgumentError("Speed cannot be zero!");
  }
  return distance / speed;
}

void example7_writeModifyTheSafe() {
  print("=== Submarine Navigation Computer ===\n");

  try {
    // Change these values to test the different error handlers.
    String targetDistance = "100";
    String engineSpeed = "0";

    double hours = safeDivide(targetDistance, engineSpeed);
    print("✅ Journey will take $hours hours.");

  } on FormatException catch (e) {
    print("❌ INPUT ERROR: Please enter numbers for navigation.");
    print("   Tech Log: $e");

  } on ArgumentError catch (e) {
    print("❌ MATH ERROR: Engine speed cannot be zero.");
    print("   Tech Log: ${e.message}");

  } catch (e) {
    // The general safety net.
    print("❌ UNKNOWN SYSTEM FAILURE: $e");
  }

  print("\nNavigation system rebooting...");
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 51: Targeted Error Catching: Handling Specific Exceptions');
  print('============================================================');

  print('\n--- Example 1: 1. RangeError (The Invalid Index) ---');
  example1_part1rangeerrortheinvalid();

  print('\n--- Example 2: 2. `FormatException` (The Wrong Language) ---');
  example2_part2formatexceptionthewrong();

  print('\n--- Example 3: 3. `ArgumentError` (Breaking the Rules) ---');
  example3_part3argumenterrorbreakingthe();

  print('\n--- Example 4: Combining `on` and `catch`: The Best of Both Worlds ---');
  example4_combiningOnAndCatch();

  print('\n--- Example 5: 🧠 Predict: The Stacking Order Trap ---');
  example5_predictTheStackingOrder();

  print('\n--- Example 6: 🧠 Predict: The Stacking Order Trap ---');
  example6_predictTheStackingOrder();

  print('\n--- Example 7: ✍️ Write & Modify: The Safe Division Calculator ---');
  example7_writeModifyTheSafe();
}
