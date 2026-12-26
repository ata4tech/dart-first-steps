// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 95: The Stream Troubleshooter: Fixing Common Data Leaks
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 95 - The Stream Troubleshooter - Fixing Common Data Leaks.dart"
// ============================================================================

import 'dart:async';

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): 👀 Recognize: The Crash
// ----------------------------------------------------------------------------
// import 'dart:async';
//
// void main() {
//   Stream<int> countdown = Stream.periodic(
//     Duration(seconds: 1),
//     (count) => count,
//   ).take(3);
//
//   // Listener 1 connects successfully.
//   countdown.listen((int number) {
//     print('UI Screen: $number');
//   });
//
//   // Error! A second listener cannot subscribe to this Stream.
//   countdown.listen((int number) {
//     print('Audio System: Beep $number');
//   });
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Fix: Use a Broadcast Stream or Combine the Tasks
// ----------------------------------------------------------------------------
// Stream<int> countdown = Stream.periodic(
//   Duration(seconds: 1),
//   (count) => count,
// ).take(3).asBroadcastStream();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Fix: Use a Broadcast Stream or Combine the Tasks
// ----------------------------------------------------------------------------
// countdown.listen((int number) {
//   print('UI Screen: $number');
//   print('Audio System: Beep $number');
// });

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Fix: Import the Library
// ----------------------------------------------------------------------------
// import 'dart:async';

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Late Letter
// ----------------------------------------------------------------------------
Future<void> example1_predictTheLateLetter() async {
  StreamController<String> gameController =
      StreamController<String>();

  gameController.stream.listen((event) {
    print('Game Event: $event');
  });

  gameController.sink.add('Player started the game.');
  gameController.sink.add('Player completed the first level.');

  // Close the StreamController.
  await gameController.close();

  // Try to send another event after closing it!
  gameController.sink.add('Player completed the final level.');
}

// ----------------------------------------------------------------------------
// Example 2: The Fix: Cancel the Subscription!
// ----------------------------------------------------------------------------
Future<void> example2_theFixCancelThe() async {
  StreamController<String> gameController =
      StreamController<String>.broadcast();

  // 1. Save the subscription.
  StreamSubscription<String> gameSub =
      gameController.stream.listen((status) {
    print('Game Status: $status');
  });

  gameController.sink.add('Level 1 Started');

  // 2. The player leaves the screen.
  print('Player left the screen. Canceling subscription...');

  await gameSub.cancel();

  // This event will not be received by the canceled listener.
  gameController.sink.add('Level 2 Started');

  await gameController.close();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Crime 5: The Impatient Receiver
// ----------------------------------------------------------------------------
// int score = 100;
// print(score);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Crime 5: The Impatient Receiver
// ----------------------------------------------------------------------------
// Stream<int> myStream = Stream.periodic(
//   Duration(seconds: 1),
//   (count) => count,
// );
//
// print(myStream); // Prints information about the Stream object.

// ----------------------------------------------------------------------------
// Example 3: The Fix: Listen for the Events
// ----------------------------------------------------------------------------
Future<void> example3_theFixListenFor() async {
  Stream<int> conveyorBelt = Stream.periodic(
    Duration(seconds: 1),
    (count) => count,
  ).take(3);

  // Wait for each item as it arrives.
  await for (int box in conveyorBelt) {
    print('Grabbed box number: $box');
  }

  print('The conveyor belt has stopped.');
}

// ----------------------------------------------------------------------------
// Example 4: Crime 6: The Late Arrival
// ----------------------------------------------------------------------------
void example4_crime6TheLate() {
  StreamController<String> notifications =
      StreamController<String>.broadcast();

  // No listeners are connected yet!
  notifications.sink.add('System update available.');

  // The listener subscribes too late.
  notifications.stream.listen((message) {
    print('Notification received: $message');
  });

  // The listener receives this notification.
  notifications.sink.add('Your settings have been saved.');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Crime 6: The Late Arrival
// ----------------------------------------------------------------------------
// Notification received: Your settings have been saved.

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Fix: Store the Latest Value Separately
// ----------------------------------------------------------------------------
// int latestScore = 500;

// ----------------------------------------------------------------------------
// Example 5: ✍️ Write &amp; Modify: The Grand Detective Challenge
// ----------------------------------------------------------------------------
Future<void> example5_writeAmpModifyThe() async {
  print('=== SPACE STATION ONLINE ===');

  // BUG 2: Two sectors need to listen to this Stream.
  // Change the controller so both can receive events.
  StreamController<String> alertSystem =
      StreamController<String>();

  // Medical Bay Listener
  alertSystem.stream.listen((alert) {
    print('🏥 Medical: $alert');
  });

  // Security Listener
  // BUG 3: Save this subscription in a variable named 'secSub'.
  alertSystem.stream.listen((alert) {
    print('🛡️ Security: $alert');
  });

  // The alarms sound!
  alertSystem.sink.add('Asteroid approaching!');
  await Future.delayed(Duration(seconds: 1));

  // The Security sector is destroyed by the asteroid!
  print('--- SECURITY SECTOR OFFLINE ---');

  // BUG 4: Cancel the Security subscription here.


  alertSystem.sink.add('Hull breach contained.');

  await alertSystem.close();
}

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
Future<void> example6_checkYourAnswerSolution() async {
  print('=== SPACE STATION ONLINE ===');

  // FIX 2: Create a Broadcast Stream.
  StreamController<String> alertSystem =
      StreamController<String>.broadcast();

  // Medical Bay Listener
  alertSystem.stream.listen((alert) {
    print('🏥 Medical: $alert');
  });

  // FIX 3: Save the Security subscription.
  StreamSubscription<String> secSub =
      alertSystem.stream.listen((alert) {
    print('🛡️ Security: $alert');
  });

  // The alarms sound!
  alertSystem.sink.add('Asteroid approaching!');
  await Future.delayed(Duration(seconds: 1));

  print('--- SECURITY SECTOR OFFLINE ---');

  // FIX 4: Cancel the Security subscription.
  await secSub.cancel();

  // Only the Medical Bay receives this message.
  alertSystem.sink.add('Hull breach contained.');

  await alertSystem.close();
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 95: The Stream Troubleshooter: Fixing Common Data Leaks');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Late Letter ---');
  await example1_predictTheLateLetter();

  print('\n--- Example 2: The Fix: Cancel the Subscription! ---');
  await example2_theFixCancelThe();

  print('\n--- Example 3: The Fix: Listen for the Events ---');
  await example3_theFixListenFor();

  print('\n--- Example 4: Crime 6: The Late Arrival ---');
  example4_crime6TheLate();

  print('\n--- Example 5: ✍️ Write &amp; Modify: The Grand Detective Challenge ---');
  await example5_writeAmpModifyThe();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  await example6_checkYourAnswerSolution();
}
