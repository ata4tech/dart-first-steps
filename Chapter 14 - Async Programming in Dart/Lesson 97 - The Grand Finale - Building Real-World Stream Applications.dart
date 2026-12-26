// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 97: The Grand Finale: Building Real-World Stream Applications
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 97 - The Grand Finale - Building Real-World Stream Applications.dart"
// ============================================================================

import 'dart:async';

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The T-Minus Machine
// ----------------------------------------------------------------------------
// 1. Create a function that returns a stream of integers
Stream<int> buildCountdownStream(int startSeconds) {
  // Produce a new event every second
  return Stream.periodic(
    Duration(seconds: 1),
    (int tick) => startSeconds - tick,
  ).take(startSeconds + 1);
}

void example1_recognizeTheTMinus() {
  print('=== LAUNCH SEQUENCE INITIATED ===');

  // 2. Get the countdown stream
  Stream<int> countdown = buildCountdownStream(5);

  // 3. Listen for countdown events
  countdown.listen(
    (int secondsLeft) {
      print('T-Minus: $secondsLeft seconds...');
    },

    // 4. Announce liftoff when the stream finishes
    onDone: () {
      print('🚀 MAIN ENGINE IGNITION. LIFTOFF!');
    },
  );
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Security Guard
// ----------------------------------------------------------------------------
class ChatService {
  // 1. Create a private Broadcast StreamController
  final StreamController<String> _chatController =
      StreamController<String>.broadcast();

  // 2. Provide public access to the stream
  Stream<String> get publicChat => _chatController.stream;

  // 3. Check every message before sending it
  void sendMessage(String author, String text) {
    // Block messages containing "FREE CASH"
    if (text.contains('FREE CASH')) {
      print('🛡️ MODERATOR BLOCKED SPAM FROM: $author');
      return;
    }

    // Send approved messages to the stream
    _chatController.sink.add('[$author]: $text');
  }
}

void example2_predictTheSecurityGuard() {
  ChatService server = ChatService();

  // Listener 1: The Chat Screen
  server.publicChat.listen(
    (message) => print('🖥️ Screen: $message'),
  );

  // Listener 2: The Analytics System
  server.publicChat.listen(
    (message) => print('📊 Analytics: Logged 1 new message.'),
  );

  // Players start sending messages
  server.sendMessage('Alice', 'Hello everyone!');
  server.sendMessage('SpamBot', 'CLICK HERE FOR FREE CASH!');
  server.sendMessage('Bob', 'Hey Alice!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Security Guard
// ----------------------------------------------------------------------------
// _chatController.sink.add('[$author]: $text');

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Central Nervous System
// ----------------------------------------------------------------------------
// import 'dart:async';
//
// // 1. Create a class to store information about each task event
// class TaskEvent {
//   final String taskName;
//   final String assignedTo;
//
//   TaskEvent(this.taskName, this.assignedTo);
// }
//
// class TaskManager {
//   // TODO 1: Create a private Broadcast StreamController
//   // It should carry TaskEvent objects.
//   // Name it '_eventBus'.
//
//
//   // TODO 2: Create a public getter named 'globalStream'
//   // It should return '_eventBus.stream'.
//
//
//   // TODO 3: Create a method named 'createTask(String name, String user)'.
//   // Inside it, add a new TaskEvent(name, user) to the stream.
//
// }
//
// void main() {
//   print('=== TASK SYSTEM ONLINE ===\n');
//
//   TaskManager manager = TaskManager();
//
//   // SYSTEM 1: The Global Audit Log
//   // TODO 4: Listen to 'globalStream'.
//   // Print:
//   // "📊 AUDIT: Task '${event.taskName}' created for ${event.assignedTo}."
//
//
//   // SYSTEM 2: Alice's Phone Notification
//   // TODO 5: Create a filtered stream from manager.globalStream.
//   // Use .where() to keep only events assigned to "Alice".
//   // Store the result in a variable named 'aliceStream'.
//
//
//   // TODO 6: Listen to 'aliceStream'.
//   // Print:
//   // "📱 ALICE PHONE: You were assigned '${event.taskName}'!"
//
//
//   // The manager creates some tasks
//   manager.createTask('Fix the server', 'Bob');
//   manager.createTask('Update the website', 'Alice');
//   manager.createTask('Buy more coffee', 'Charlie');
// }

// ----------------------------------------------------------------------------
// Shared Declarations: ✍️ Write &amp; Modify: The Central Nervous System (Starter Helper Declarations)
// ----------------------------------------------------------------------------
// 1. Create a class to store information about each task event
class TaskEvent {
  final String taskName;
  final String assignedTo;

  TaskEvent(this.taskName, this.assignedTo);
}

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
// (Keep the TaskEvent class from the starter code above)

class TaskManager {
  // 1 & 2. Create the Broadcast Event Bus
  final StreamController<TaskEvent> _eventBus =
      StreamController<TaskEvent>.broadcast();

  Stream<TaskEvent> get globalStream => _eventBus.stream;

  // 3. Send new task events to the stream
  void createTask(String name, String user) {
    _eventBus.sink.add(TaskEvent(name, user));
  }
}

void example3_checkYourAnswerSolution() {
  print('=== TASK SYSTEM ONLINE ===\n');

  TaskManager manager = TaskManager();

  // 4. The Global Listener: Receives every task event
  manager.globalStream.listen((event) {
    print(
      "📊 AUDIT: Task '${event.taskName}' created for ${event.assignedTo}.",
    );
  });

  // 5. Create a stream that keeps only Alice's tasks
  Stream<TaskEvent> aliceStream = manager.globalStream.where(
    (event) => event.assignedTo == 'Alice',
  );

  // 6. Alice's notification listener
  aliceStream.listen((event) {
    print("📱 ALICE PHONE: You were assigned '${event.taskName}'!");
  });

  // Create some tasks
  manager.createTask('Fix the server', 'Bob');
  manager.createTask('Update the website', 'Alice');
  manager.createTask('Buy more coffee', 'Charlie');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 1: Run it
// ----------------------------------------------------------------------------
// event.assignedTo == 'Alice'

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// 💻 BOB LAPTOP: Get to work on 'Fix the server'!

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 97: The Grand Finale: Building Real-World Stream Applications');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The T-Minus Machine ---');
  example1_recognizeTheTMinus();

  print('\n--- Example 2: 🧠 Predict: The Security Guard ---');
  example2_predictTheSecurityGuard();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example3_checkYourAnswerSolution();
}
