// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 93: Controlling the Flow: Understanding `StreamController`
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 93 - Controlling the Flow - Understanding StreamController.dart"
// ============================================================================

import 'dart:async';

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Spy Radio
// ----------------------------------------------------------------------------
void example1_recognizeTheSpyRadio() {
  print('1. Building the Spy Radio...');

  // Create a controller that carries String messages
  StreamController<String> spyRadio = StreamController<String>();

  // THE EARPIECE (Output):
  // The agent listens for incoming messages
  spyRadio.stream.listen((String message) {
    print('Agent heard: $message');
  });

  print('2. The Agent is listening. Headquarters is preparing to send...');

  // THE FUNNEL (Input):
  // Headquarters sends messages using sink.add()
  spyRadio.sink.add('Infiltrate the base.');
  spyRadio.sink.add('Grab the secret files.');
  spyRadio.sink.add('Escape to the helicopter!');
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Jammed Signal
// ----------------------------------------------------------------------------
void example2_predictTheJammedSignal() {
  StreamController<String> radio = StreamController<String>();

  // Listen for both messages and errors
  radio.stream.listen(
    (String message) {
      print('Message: $message');
    },
    onError: (Object error) {
      print('🚨 RED ALERT: $error');
    },
  );

  // Headquarters sends messages and an error
  radio.sink.add('All clear in Sector A.');
  radio.sink.addError(Exception('Enemy jamming signal!'));
  radio.sink.add('Testing, testing... is this thing on?');
}

// ----------------------------------------------------------------------------
// Example 3: Shutting Down the Machine (`close`)
// ----------------------------------------------------------------------------
Future<void> example3_shuttingDownTheMachine() async {
  StreamController<int> countdown = StreamController<int>();

  countdown.stream.listen(
    (int number) => print('T-Minus $number'),
    onDone: () => print('🚀 LIFTOFF! The Stream is closed.'),
  );

  countdown.sink.add(3);
  countdown.sink.add(2);
  countdown.sink.add(1);

  // We are finished! Close the controller.
  await countdown.close();

  // Adding data after closing is not allowed!
  // countdown.sink.add(0); // This would throw a StateError.
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The "No Touching" Rule (Private Controllers)
// ----------------------------------------------------------------------------
// controller.sink.add(999999);

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The "No Touching" Rule (Private Controllers)
// ----------------------------------------------------------------------------
// import 'dart:async';
//
// class GameEngine {
//   // 1. Keep the controller private
//   final StreamController<int> _scoreController =
//       StreamController<int>();
//
//   // 2. Expose only the Stream
//   Stream<int> get scoreStream => _scoreController.stream;
//
//   // 3. Add points from inside the class
//   void completeRace() {
//     print('Race completed! Adding 100 points...');
//     _scoreController.sink.add(100);
//   }
//
//   // 4. Close the controller when the game ends
//   Future<void> shutDownGame() async {
//     await _scoreController.close();
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Racing Game Announcer
// ----------------------------------------------------------------------------
// import 'dart:async';
//
// class RaceAnnouncer {
//   // TODO 1: Create a private StreamController<String>.
//   // Name it '_raceController'.
//
//
//   // TODO 2: Create a public getter named 'raceStream'.
//   // It should expose only the controller's Stream.
//
//
//   // TODO 3: Create a method named 'announce(String event)'.
//   // Use the controller's sink to send the event.
//
//
//   // TODO 4: Create a method named 'endRace()'.
//   // It should close the controller safely.
// }
//
// void main() async {
//   print('=== RACE STARTING ===');
//
//   RaceAnnouncer announcer = RaceAnnouncer();
//
//   // TODO 5: Listen to announcer.raceStream.
//   // Print "Player sees: $message" for each event.
//   // When the Stream closes, print:
//   // "The race is over. Time to celebrate!"
//
//
//   // The announcer controls when each event is sent!
//   announcer.announce('The race is about to begin!');
//   await Future.delayed(Duration(seconds: 1));
//
//   announcer.announce('The racers are approaching the final lap!');
//   await Future.delayed(Duration(seconds: 1));
//
//   announcer.announce('The race is over! The winner crosses the finish line!');
//   // TODO 6: End the race by closing the controller.
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
class RaceAnnouncer {
  // 1. Create a private controller
  final StreamController<String> _raceController =
      StreamController<String>();

  // 2. Expose only the Stream
  Stream<String> get raceStream => _raceController.stream;

  // 3. Send a race event
  void announce(String event) {
    _raceController.sink.add(event);
  }

  // 4. Close the controller
  Future<void> endRace() async {
    await _raceController.close();
  }
}

Future<void> example4_checkYourAnswerSolution() async {
  print('=== RACE STARTING ===');
  RaceAnnouncer announcer = RaceAnnouncer();

  // 5. Players listen for race events
  announcer.raceStream.listen(
    (String message) => print('Player sees: $message'),
    onDone: () => print('The race is over. Time to celebrate!'),
  );

  announcer.announce('The race is about to begin!');
  await Future.delayed(Duration(seconds: 1));

  announcer.announce('The racers are approaching the final lap!');
  await Future.delayed(Duration(seconds: 1));

  announcer.announce('The race is over! The winner crosses the finish line!');

  // 6. End the race
  await announcer.endRace();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// announcer._raceController.sink.add('The race results have been changed!');

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 93: Controlling the Flow: Understanding `StreamController`');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Spy Radio ---');
  example1_recognizeTheSpyRadio();

  print('\n--- Example 2: 🧠 Predict: The Jammed Signal ---');
  example2_predictTheJammedSignal();

  print('\n--- Example 3: Shutting Down the Machine (`close`) ---');
  await example3_shuttingDownTheMachine();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  await example4_checkYourAnswerSolution();
}
