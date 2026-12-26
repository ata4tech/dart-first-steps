// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 7 — Exceptions
// Lesson:  Lesson 50: Building Safety Nets: Catching and Handling Runtime Exceptions
// Run:     dart run "Chapter 7 - Exceptions/Lesson 50 - Building Safety Nets - Catching and Handling Runtime Exceptions.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): When an Operation Fails
// ----------------------------------------------------------------------------
// void main() {
//   // Simulate a user entering text instead of a number
//   String secretCodeText = "Forty-Two";
//
//   print("Attempting to crack the vault...");
//
//   // Try to convert the text into an integer
//   int code = int.parse(secretCodeText); // Error!
//   print("The vault is open! Code: $code");
//   print("This line never runs.");
// }

// ----------------------------------------------------------------------------
// Example 1: The Solution: The Try-Catch Block
// ----------------------------------------------------------------------------
void example1_theSolutionTheTry() {
  String secretCodeText = "Forty-Two";

  print("Attempting to crack the vault...");

  try {
    // 1. Attempt the conversion
    int code = int.parse(secretCodeText);

    print("The vault is open! Code: $code");

  } catch (e) {
    // 2. Handle the exception
    print("🚨 Alarm triggered! Invalid code format detected.");
    print("Error Report: $e");
  }

  // 3. Continue running after handling the exception
  print("Rebooting security cameras... Vault remains locked.");
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: Store Profits (Success vs. Failure)
// ----------------------------------------------------------------------------
void example2_predictStoreProfitsSuccess() {
  int profitPoints = 100;
  int employeeCount = 4;

  try {
    int pointsPerEmployee = profitPoints ~/ employeeCount;
    print("Every employee gets $pointsPerEmployee points!");
  } catch (e) {
    print("Math disaster: $e");
  }
  print("Calculations complete.");
}

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: Store Profits (Success vs. Failure)
// ----------------------------------------------------------------------------
void example3_predictStoreProfitsSuccess() {
  int profitPoints = 100;
  int employeeCount = 0;

  try {
    int pointsPerEmployee = profitPoints ~/ employeeCount;
    print("Every employee gets $pointsPerEmployee points!");
  } catch (e) {
    print("Math disaster: $e");
  }
  print("Calculations complete.");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: Store Profits (Success vs. Failure)
// ----------------------------------------------------------------------------
// Every employee gets 25 points!
// Calculations complete.

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: Store Profits (Success vs. Failure)
// ----------------------------------------------------------------------------
// Math disaster: IntegerDivisionByZeroException
// Calculations complete.

// ----------------------------------------------------------------------------
// Example 4: Creating Your Own Exceptions (`throw`)
// ----------------------------------------------------------------------------
void example4_creatingYourOwnExceptions() {
  String scannedEntity = "Zorgon";

  try {
    print("Scanning entity...");

    if (scannedEntity == "Zorgon") {
      // Trigger an exception manually
      throw Exception("ALIEN INTRUDER DETECTED in Sector 4!");
    }
    print("Entity is human. Welcome aboard.");

  } catch (e) {
    // Handle the exception we created
    print("Activating blast doors! Reason: $e");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Shield vs. Radar (When NOT to Use Try-Catch)
// ----------------------------------------------------------------------------
// int aliens = 0;
// try {
//   int blastersNeeded = 100 ~/ aliens;
// } catch (e) {
//   print("Cannot divide by zero.");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Shield vs. Radar (When NOT to Use Try-Catch)
// ----------------------------------------------------------------------------
// int aliens = 0;
// if (aliens != 0) {
//   int blastersNeeded = 100 ~/ aliens;
// } else {
//   print("No aliens detected. Keep your blasters holstered.");
// }

// ----------------------------------------------------------------------------
// Example 5: ✍️ Write &amp; Modify: The Mars Rover
// ----------------------------------------------------------------------------
// A function that simulates downloading weather data from Earth
String downloadEarthWeather() {
  // A solar storm interrupts the connection!
  throw Exception("Solar Flare interrupted the signal!");
}

void example5_writeAmpModifyThe() {
  print("Mars Rover booting up...");

  try {
    print("Attempting to contact Earth...");

    // Attempt to download the weather data
    String weatherData = downloadEarthWeather();

    print("Data received: $weatherData");

  } catch (e) {
    // Handle the failed connection
    print("📡 Communication Failure!");
    print("Diagnostic: $e");
    print("Switching to offline autopilot mode.");
  }
  print("Rover continues exploring the red planet.");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
// throw Exception("Solar Flare interrupted the signal!");

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
// return "Sunny with a chance of asteroids.";

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 50: Building Safety Nets: Catching and Handling Runtime Exceptions');
  print('============================================================');

  print('\n--- Example 1: The Solution: The Try-Catch Block ---');
  example1_theSolutionTheTry();

  print('\n--- Example 2: 🧠 Predict: Store Profits (Success vs. Failure) ---');
  example2_predictStoreProfitsSuccess();

  print('\n--- Example 3: 🧠 Predict: Store Profits (Success vs. Failure) ---');
  example3_predictStoreProfitsSuccess();

  print('\n--- Example 4: Creating Your Own Exceptions (`throw`) ---');
  example4_creatingYourOwnExceptions();

  print('\n--- Example 5: ✍️ Write &amp; Modify: The Mars Rover ---');
  example5_writeAmpModifyThe();
}
