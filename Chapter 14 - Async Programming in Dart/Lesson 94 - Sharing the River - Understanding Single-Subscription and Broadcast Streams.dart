// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 94: Sharing the River: Understanding Single-Subscription and Broadcast Streams
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 94 - Sharing the River - Understanding Single-Subscription and Broadcast Streams.dart"
// ============================================================================

import 'dart:async';

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Blocked Listener
// ----------------------------------------------------------------------------
void example1_recognizeTheBlockedListener() {
  print('1. Creating the private Stream...');

  // A stream that produces three numbers!
  Stream<int> privateStream = Stream.periodic(
    Duration(seconds: 1),
    (int count) => count,
  ).take(3);

  // Listener 1 connects successfully!
  privateStream.listen((int data) {
    print('Listener 1 received: $data');
  });

  print('2. Trying to connect Listener 2...');

  // Listener 2 tries to join the same stream!
  try {
    privateStream.listen((int data) {
      print('Listener 2 received: $data');
    });
  } catch (error) {
    // Dart rejects the second listener!
    print('ERROR: $error');
  }
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Live Broadcast
// ----------------------------------------------------------------------------
Future<void> example2_predictTheLiveBroadcast() async {
  // Create a broadcast controller!
  StreamController<String> gameRadio =
      StreamController<String>.broadcast();

  // The UI listens to the stream
  gameRadio.stream.listen((String event) {
    print("🖥️ UI: Flashing '$event' on screen!");
  });

  // The Audio System listens to the same stream
  gameRadio.stream.listen((String event) {
    print("🎵 AUDIO: Playing sound for '$event'!");
  });

  // Send an event to all active listeners
  gameRadio.sink.add('Boss Defeated!');

  await gameRadio.close();
}

// ----------------------------------------------------------------------------
// Example 3: The Danger of Live Radio (Missing Past Events)
// ----------------------------------------------------------------------------
void example3_theDangerOfLive() {
  StreamController<int> radio = StreamController<int>.broadcast();

  // Listener 1 connects before the first event
  radio.stream.listen((data) {
    print('Early Listener heard: $data');
  });

  // Send the first event
  radio.sink.add(100);

  // Listener 2 connects after the first event
  radio.stream.listen((data) {
    print('Late Listener heard: $data');
  });

  // Send the second event
  radio.sink.add(200);
}

// ----------------------------------------------------------------------------
// Example 4: Hanging Up the Phone (`StreamSubscription`)
// ----------------------------------------------------------------------------
Future<void> example4_hangingUpThePhone() async {
  Stream<int> rapidStream = Stream.periodic(
    Duration(milliseconds: 500),
    (count) => count,
  );

  // 1. Store the subscription created by .listen()
  StreamSubscription<int> myConnection = rapidStream.listen((data) {
    print('Received: $data');
  });

  // 2. Let the stream run for two seconds
  await Future.delayed(Duration(seconds: 2));

  // 3. Cancel the subscription
  print('Hanging up the connection!');
  await myConnection.cancel();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Space Station Alarm System
// ----------------------------------------------------------------------------
// import 'dart:async';
//
// class SpaceStation {
//   // TODO 1: Create a private broadcast StreamController.
//   // It should carry Strings and be named _alarmController.
//
//
//   // TODO 2: Create a public getter named 'alarms'.
//   // It should expose only the controller's stream.
//
//
//   // TODO 3: Create a method named 'triggerAlarm(String message)'.
//   // It should add the message to the controller's sink.
//
//
//   // TODO 4: Create a method named 'shutdown()'.
//   // It should close the controller safely.
//
// }
//
// void main() async {
//   print('=== STATION ONLINE ===');
//
//   SpaceStation station = SpaceStation();
//
//   // TODO 5: Create a listener for the Medical Bay.
//   // Print: "🏥 MEDICAL BAY: Preparing beds for $message"
//
//
//   // TODO 6: Create a listener for Engineering.
//   // Print: "🔧 ENGINEERING: Sealing bulkheads for $message"
//
//
//   // TODO 7: Create a listener for the Hangar.
//   // Print: "🚀 HANGAR: Locking down ships for $message"
//
//
//   print('All sectors listening...');
//
//   // The computer detects a hull breach!
//   station.triggerAlarm('Hull Breach in Sector 7!');
//
//   // Give the listeners time to receive the alarm
//   await Future.delayed(Duration(seconds: 1));
//
//   // TODO 8: Shut down the station's alarm controller.
//
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
class SpaceStation {
  // 1 & 2: Create the private controller and public stream getter
  final StreamController<String> _alarmController =
      StreamController<String>.broadcast();

  Stream<String> get alarms => _alarmController.stream;

  // 3: Send an alarm message
  void triggerAlarm(String message) {
    _alarmController.sink.add(message);
  }

  // 4: Close the controller
  Future<void> shutdown() async {
    await _alarmController.close();
  }
}

Future<void> example5_checkYourAnswerSolution() async {
  print('=== STATION ONLINE ===');

  SpaceStation station = SpaceStation();

  // 5, 6 & 7: Connect all three sectors
  station.alarms.listen((String message) {
    print('🏥 MEDICAL BAY: Preparing beds for $message');
  });

  station.alarms.listen((String message) {
    print('🔧 ENGINEERING: Sealing bulkheads for $message');
  });

  station.alarms.listen((String message) {
    print('🚀 HANGAR: Locking down ships for $message');
  });

  print('All sectors listening...');

  // Broadcast the alarm
  station.triggerAlarm('Hull Breach in Sector 7!');

  await Future.delayed(Duration(seconds: 1));

  // 8: Shut down the controller
  await station.shutdown();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// station.triggerAlarm('Hull Breach in Sector 7!');

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 94: Sharing the River: Understanding Single-Subscription and Broadcast Streams');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Blocked Listener ---');
  example1_recognizeTheBlockedListener();

  print('\n--- Example 2: 🧠 Predict: The Live Broadcast ---');
  await example2_predictTheLiveBroadcast();

  print('\n--- Example 3: The Danger of Live Radio (Missing Past Events) ---');
  example3_theDangerOfLive();

  print('\n--- Example 4: Hanging Up the Phone (`StreamSubscription`) ---');
  await example4_hangingUpThePhone();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  await example5_checkYourAnswerSolution();
}
