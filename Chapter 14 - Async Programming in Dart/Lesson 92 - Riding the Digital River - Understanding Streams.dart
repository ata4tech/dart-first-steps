// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 92: Riding the Digital River: Understanding Streams
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 92 - Riding the Digital River - Understanding Streams.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Live Ticker
// ----------------------------------------------------------------------------
void example1_recognizeTheLiveTicker() {
  print('1. Program Started.');

  // Create a Stream that produces a number every second.
  Stream<int> numberMachine = Stream.periodic(
    Duration(seconds: 1),
    (int count) => count,
  );

  // The Stream exists, but we haven't started listening yet.
  print('2. Machine built, but nobody is watching.');

  // Start listening to the Stream.
  numberMachine.listen((int number) {
    print('Caught a number: $number');
  });

  // Continue executing the rest of main().
  print('3. Program finished main code. Listener is still active!');
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Countdown Timer
// ----------------------------------------------------------------------------
void example2_predictTheCountdownTimer() {
  print('Initializing launch sequence...');

  Stream<int> launchTimer = Stream.periodic(
    Duration(seconds: 1),
    (int count) => 3 - count,
  );

  // Receive only the first 3 items.
  launchTimer.take(3).listen(
    (int secondsLeft) {
      print('T-Minus: $secondsLeft...');
    },
    onDone: () {
      print('🚀 LIFTOFF!');
    },
  );
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Countdown Timer
// ----------------------------------------------------------------------------
// Initializing launch sequence...
//
// (1 second passes)
// T-Minus: 3...
//
// (1 second passes)
// T-Minus: 2...
//
// (1 second passes)
// T-Minus: 1...
//
// 🚀 LIFTOFF!

// ----------------------------------------------------------------------------
// Reference Snippet (Code fragment / illustrative snippet): Building Your Own River (`async*` and `yield`)
// ----------------------------------------------------------------------------
// // Create a function that produces a Stream of Strings.
// Stream<String> welcomePlayers(List<String> players) async* {
//
//   for (String player in players) {
//     // Wait one second before sending the next message.
//     await Future.delayed(Duration(seconds: 1));
//
//     // Send a welcome message into the Stream.
//     yield 'Welcome to the server, $player!';
//   }
//
//   // The Stream closes automatically when the function finishes.
// }
//
// void main() {
//   List<String> newPlayers = ['Alice', 'Bob', 'Charlie'];
//
//   // Listen for the welcome messages.
//   welcomePlayers(newPlayers).listen((String message) {
//     print(message);
//   });
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: UNDEFINED_FUNCTION)): The Alternative: Processing the River (`await for`)
// ----------------------------------------------------------------------------
// Future<void> main() async {
//   Stream<String> playerStream = welcomePlayers(['Alice', 'Bob']);
//
//   print('Waiting for players...');
//
//   // Wait for each message as it arrives.
//   await for (String message in playerStream) {
//     print('Received: $message');
//   }
//
//   // This runs after the Stream closes.
//   print('All players have joined.');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Traffic Light Simulator
// ----------------------------------------------------------------------------
// // TODO 1: Create a function named runTrafficLight()
// // that returns a Stream<String> and uses async*.
//
//                runTrafficLight()        {
//
//   // Keep the traffic light running continuously.
//   while (true) {
//
//     // TODO 2: Send "🔴 RED" into the Stream.
//     // Then wait for 3 seconds.
//
//
//     // TODO 3: Send "🟢 GREEN" into the Stream.
//     // Then wait for 3 seconds.
//
//
//     // TODO 4: Send "🟡 YELLOW" into the Stream.
//     // Then wait for 1 second.
//
//   }
// }
//
// // TODO 5: Add async to main().
// void main() {
//   print('=== INTERSECTION ONLINE ===');
//
//   // TODO 6: Call runTrafficLight().
//   // Use .take(5) to receive only 5 signals.
//   // Attach .listen() to print each signal.
//
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Code fragment / illustrative snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// // 1. Create the Stream generator.
// Stream<String> runTrafficLight() async* {
//   while (true) {
//
//     // 2. Red signal
//     yield '🔴 RED';
//     await Future.delayed(Duration(seconds: 3));
//
//     // 3. Green signal
//     yield '🟢 GREEN';
//     await Future.delayed(Duration(seconds: 3));
//
//     // 4. Yellow signal
//     yield '🟡 YELLOW';
//     await Future.delayed(Duration(seconds: 1));
//   }
// }
//
// // 5. Make main() asynchronous.
// void main() {
//   print('=== INTERSECTION ONLINE ===');
//
//   // 6. Listen to the first 5 signals.
//   runTrafficLight().take(5).listen((String signal) {
//     print('Light changed to: $signal');
//   });
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// await for (String signal in runTrafficLight()) {
//   print('Light changed to: $signal');
// }

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 92: Riding the Digital River: Understanding Streams');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Live Ticker ---');
  example1_recognizeTheLiveTicker();

  print('\n--- Example 2: 🧠 Predict: The Countdown Timer ---');
  example2_predictTheCountdownTimer();
}
