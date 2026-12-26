// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 89: The Anatomy of a Future: Understanding States, Callbacks, and the Event Loop
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 89 - The Anatomy of a Future - Understanding States, Callbacks, and the Event Loop.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): State 1: Pending (The Waiting Game)
// ----------------------------------------------------------------------------
// Future<String> weather = fetchWeatherData();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Opening the Box (The Callback)
// ----------------------------------------------------------------------------
// String result = await fetchWeatherData();

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Leaving Instructions for Later
// ----------------------------------------------------------------------------
void example1_recognizeLeavingInstructionsFor() {
  print("1. Ordering pizza...");

  // Start a task that takes 3 seconds.
  // We don't use await, so this function keeps going.
  Future.delayed(Duration(seconds: 3)).then((_) {
    // This callback runs when the Future completes successfully.
    print("3. Eating hot pizza!");
  });

  // Dart reaches this line without waiting for the pizza.
  print("2. Setting the table...");
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Double Sticky Note
// ----------------------------------------------------------------------------
Future<String> riskyDownload() async {
  await Future.delayed(Duration(seconds: 1));
  throw Exception("The satellite is offline!");
}

Future<void> example2_predictTheDoubleSticky() async {
  print("Starting download...");

  riskyDownload().then((data) {
    print("Success! Data: $data");
  }).catchError((error) {
    print("Failed! Reason: $error");
  });

  print("Doing other work...");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Space Station Diagnostics
// ----------------------------------------------------------------------------
// // 1. The Asynchronous Task
// Future<String> runDiagnostics(bool shouldFail) async {
//   print("Scanner: Running deep system scan...");
//
//   await Future.delayed(Duration(seconds: 2));
//
//   if (shouldFail) {
//     throw Exception("Hull breach detected in Sector 4!");
//   }
//
//   return "All systems operational.";
// }
//
// void main() {
//   print("=== STATION BOOTUP ===");
//
//   // TODO 1: Call runDiagnostics and pass false.
//   // Do NOT use await. We want to practice callbacks!
//
//   // TODO 2: Attach a .then() callback.
//   // Print "✅ Status: $result"
//
//   // TODO 3: Attach a .catchError() callback.
//   // Print "🚨 ALERT: $error"
//
//   print("=== BOOTUP COMPLETE ===");
//   print("Waiting for scanner results...");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// runDiagnostics(false).then((result) {
//   print("✅ Status: $result");
// }).catchError((error) {
//   print("🚨 ALERT: $error");
// });

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// runDiagnostics(false)

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// runDiagnostics(true)

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 89: The Anatomy of a Future: Understanding States, Callbacks, and the Event Loop');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Leaving Instructions for Later ---');
  example1_recognizeLeavingInstructionsFor();

  print('\n--- Example 2: 🧠 Predict: The Double Sticky Note ---');
  await example2_predictTheDoubleSticky();
}
