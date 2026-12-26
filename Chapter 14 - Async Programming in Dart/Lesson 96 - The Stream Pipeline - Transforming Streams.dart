// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 96: The Stream Pipeline: Transforming Streams
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 96 - The Stream Pipeline - Transforming Streams.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Operator Chain
// ----------------------------------------------------------------------------
Future<void> example1_recognizeTheOperatorChain() async {
  print('Starting the factory...');

  // The raw materials: numbers from 1 to 6
  Stream<int> rawData = Stream.fromIterable([1, 2, 3, 4, 5, 6]);

  // THE PIPELINE!
  Stream<String> finishedProducts = rawData
      .where((int number) => number.isEven) // Keep only even numbers: 2, 4, 6
      .map((int number) => number * 10)     // Multiply each number by 10: 20, 40, 60
      .map((int number) => 'Score: $number'); // Turn each number into text

  // Collect the finished products
  await for (String product in finishedProducts) {
    print(product);
  }
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Security Checkpoint
// ----------------------------------------------------------------------------
Future<void> example2_predictTheSecurityCheckpoint() async {
  Stream<int> passwords = Stream.fromIterable([123, 999, 456, 999, 789, 999]);

  Stream<int> safePasswords = passwords
      .skip(2)
      .where((int pass) => pass == 999)
      .take(1);

  await for (int pass in safePasswords) {
    print('Accepted Password: $pass');
  }
}

// ----------------------------------------------------------------------------
// Example 3: The Aggregation Station (`.reduce`)
// ----------------------------------------------------------------------------
Future<void> example3_theAggregationStationReduce() async {
  Stream<int> points = Stream.fromIterable([10, 20, 30]);

  // Wait for the stream to finish and calculate the total
  int totalScore = await points.reduce(
    (int currentTotal, int newPoint) {
      return currentTotal + newPoint;
    },
  );

  print('Final Boss Defeated! Total Score: $totalScore');
  // Output: Final Boss Defeated! Total Score: 60
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Space Debris Sweeper
// ----------------------------------------------------------------------------
// void main() async {
//   print('=== RADAR ONLINE ===');
//
//   // The raw radar data
//   Stream<int> spaceDebris =
//       Stream.fromIterable([10, 80, 20, 100, 40, 100, 150]);
//
//   // TODO 1: Use .skip() to ignore the first 2 items.
//   // TODO 2: Use .where() to keep sizes greater than or equal to 50.
//   // TODO 3: Use .distinct() to remove consecutive duplicates.
//   // TODO 4: Use .map() to create a warning message.
//
//   Stream<String> targetingSystem = spaceDebris
//       // Connect your operators here!
//       ;
//
//   // TODO 5: Use an await for loop to print every warning.
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
Future<void> example4_checkYourAnswerSolution() async {
  print('=== RADAR ONLINE ===');

  Stream<int> spaceDebris =
      Stream.fromIterable([10, 80, 20, 100, 40, 100, 150]);

  // 1, 2, 3, and 4: Build the defense pipeline!
  Stream<String> targetingSystem = spaceDebris
      .skip(2)
      .where((int size) => size >= 50)
      .distinct()
      .map((int size) => 'Target Locked: ${size}m!');

  // 5: Print the warnings
  await for (String alert in targetingSystem) {
    print(alert);
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 96: The Stream Pipeline: Transforming Streams');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Operator Chain ---');
  await example1_recognizeTheOperatorChain();

  print('\n--- Example 2: 🧠 Predict: The Security Checkpoint ---');
  await example2_predictTheSecurityCheckpoint();

  print('\n--- Example 3: The Aggregation Station (`.reduce`) ---');
  await example3_theAggregationStationReduce();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  await example4_checkYourAnswerSolution();
}
