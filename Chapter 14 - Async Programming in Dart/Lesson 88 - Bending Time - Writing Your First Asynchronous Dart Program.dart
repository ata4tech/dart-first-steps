// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 88: Bending Time: Writing Your First Asynchronous Dart Program
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 88 - Bending Time - Writing Your First Asynchronous Dart Program.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Shared Declarations: 👀 Recognize: The Promise of Tomorrow
// ----------------------------------------------------------------------------
// Future<String> means this function will provide
// a String value when its task finishes.
Future<String> fetchWeather() async {

  // Wait for 2 seconds to simulate getting weather data.
  await Future.delayed(Duration(seconds: 2));

  // Return the weather information.
  return "22°C, Sunny";
}

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Pause Button
// ----------------------------------------------------------------------------
Future<void> example1_predictThePauseButton() async {
  print("1. App Started.");
  print("2. Contacting satellite...");

  // 2. Wait for the weather data to arrive.
  String weatherData = await fetchWeather();

  // 3. This line runs after the Future completes.
  print("3. Received: $weatherData");
}

// ----------------------------------------------------------------------------
// Example 2: Starting a Task Without Waiting
// ----------------------------------------------------------------------------
Future<void> example2_startingATaskWithout() async {
  print("1. Ordering Pizza...");

  // Start the asynchronous task without waiting for it.
  Future<String> pizzaBuzzer = fetchWeather();

  // Do other work while the task is running.
  print("2. Setting the table...");
  print("3. Pouring the drinks...");

  // Now wait for the Future and get its result.
  String hotPizza = await pizzaBuzzer;

  print("4. The result is: $hotPizza");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Space Station Boot-Up
// ----------------------------------------------------------------------------
// // TODO 1: Create an async function named bootOxygen()
// // It should return Future<String>.
// // Wait for 3 seconds, then return "Oxygen flowing!"
//
//
//
// // TODO 2: Create an async function named bootComms()
// // It should return Future<String>.
// // Wait for 1 second, then return "Comms online!"
//
//
//
// // TODO 3: Add the async keyword to main().
// void main() {
//   print("=== STATION BOOT SEQUENCE INITIATED ===");
//
//   // TODO 4: Use await to start the oxygen system.
//   // Store the result in a String and print it.
//
//
//   // TODO 5: Use await to start the communication system.
//   // Store the result in a String and print it.
//
//
//   print("=== STATION FULLY OPERATIONAL ===");
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
// 1. Oxygen System
Future<String> bootOxygen() async {
  await Future.delayed(Duration(seconds: 3));
  return "Oxygen flowing!";
}

// 2. Communication System
Future<String> bootComms() async {
  await Future.delayed(Duration(seconds: 1));
  return "Comms online!";
}

Future<void> example3_checkYourAnswerSolution() async {
  print("=== STATION BOOT SEQUENCE INITIATED ===");

  // 4. Start the oxygen system and wait for it.
  String oxyStatus = await bootOxygen();
  print(oxyStatus);

  // 5. Start the communication system and wait for it.
  String commStatus = await bootComms();
  print(commStatus);

  print("=== STATION FULLY OPERATIONAL ===");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Test Your Code
// ----------------------------------------------------------------------------
// Future<String> oxyBuzzer = bootOxygen();
// Future<String> commBuzzer = bootComms();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Test Your Code
// ----------------------------------------------------------------------------
// String oxyStatus = await oxyBuzzer;
// print(oxyStatus);
//
// String commStatus = await commBuzzer;
// print(commStatus);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 88: Bending Time: Writing Your First Asynchronous Dart Program');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Pause Button ---');
  await example1_predictThePauseButton();

  print('\n--- Example 2: Starting a Task Without Waiting ---');
  await example2_startingATaskWithout();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  await example3_checkYourAnswerSolution();
}
