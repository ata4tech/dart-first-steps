// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 98: The Power of Persistent Storage: Working with Files in Dart
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 98 - Working with Files–The Power of Persistent Storage.dart"
// ============================================================================

import 'dart:convert';
import 'dart:io';

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Writing Your First File
// ----------------------------------------------------------------------------
Future<void> example1_recognizeWritingYourFirst() async {
  print('1. Accessing the filing cabinet...');



  // 2. Create a File object that points to save_data.txt.

  File myFile = File('save_data.txt');



  print('2. Saving the high score...');



  // 3. Write text into the file.

  await myFile.writeAsString('Player1_Score: 9999');



  print('3. Game saved successfully!');
}

// ----------------------------------------------------------------------------
// Example 2: Reading from the Filing Cabinet
// ----------------------------------------------------------------------------
Future<void> example2_readingFromTheFiling() async {
  File myFile = File('save_data.txt');

  String savedData = await myFile.readAsString();

  print('Saved Game Data: $savedData');
}

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: What If the File Is Missing?
// ----------------------------------------------------------------------------
Future<void> example3_predictWhatIfThe() async {
  File myFile = File('secret_level.txt');

  // Check whether the file exists.

  if (await myFile.exists()) {

    String fileData = await myFile.readAsString();
    print('Level Loaded: $fileData');
  } else {
    print('ERROR: Save file is missing!');
  }
}

// ----------------------------------------------------------------------------
// Example 4: Streaming a Massive File (`openRead`)
// ----------------------------------------------------------------------------
Future<void> example4_streamingAMassiveFile() async {
  File massiveLog = File('server_logs.txt');

  // Open the file as a stream and prepare its contents.
  Stream<String> lineStream = massiveLog
      .openRead()
      .transform(utf8.decoder)
      .transform(LineSplitter());

  // Process the file one line at a time.
  await for (String singleLine in lineStream) {
    print(singleLine);
  }
}

// ----------------------------------------------------------------------------
// Example 5: Writing a Massive File (`IOSink`)
// ----------------------------------------------------------------------------
Future<void> example5_writingAMassiveFile() async {
  File report = File('monthly_report.txt');

  // Open a writing connection to the file.
  IOSink sink = report.openWrite();

  // Write 1,000 lines into the file.
  for (int i = 0; i < 1000; i++) {
    sink.writeln('Report Line Number: $i');
  }

  // Close the writing connection when finished.
  await sink.close();
  print('Report generated successfully!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Server Log Auditor
// ----------------------------------------------------------------------------
// import 'dart:io';
// import 'dart:convert';
//
// void main() async {
//   print('=== LOG AUDITOR ONLINE ===');
//
//   // 1. Create a sample log file for testing.
//   File serverLog = File('server.log');
//   await serverLog.writeAsString(
//     '[INFO] System booted.\n'
//     '[ERROR] Database crashed!\n'
//     '[INFO] User logged in.\n'
//     '[ERROR] Hack attempt detected!\n'
//   );
//   // TODO 1: Create a File object named reportFile
//   // pointing to "alert_report.txt".
//
//   // TODO 2: Open an IOSink named sink
//   // using reportFile.openWrite().
//
//   // TODO 3: Create a Stream<String> named lines.
//   // Open serverLog using openRead().
//   // Convert the bytes using utf8.decoder.
//   // Separate the text using LineSplitter().
//
//   // TODO 4: Use an await for loop to process each line.
//
//   // If a line contains "[ERROR]", write it to sink
//   // using sink.writeln(line).
//
//   // TODO 5: Close the sink.
//
//   print('=== AUDIT COMPLETE ===');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
//   // 1. Create the output file.
//   File reportFile = File('alert_report.txt');
//
//   // 2. Open the writing connection.
//   IOSink sink = reportFile.openWrite();
//
//   // 3. Open the input file as a stream.
//   Stream<String> lines = serverLog
//       .openRead()
//       .transform(utf8.decoder)
//       .transform(LineSplitter());
//
//   // 4. Process each line and keep only errors.
//   await for (String line in lines) {
//     if (line.contains('[ERROR]')) {
//       sink.writeln(line);
//     }
//   }
//
//   // 5. Close the writing connection.
//   await sink.close();

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 98: The Power of Persistent Storage: Working with Files in Dart');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Writing Your First File ---');
  await example1_recognizeWritingYourFirst();

  print('\n--- Example 2: Reading from the Filing Cabinet ---');
  await example2_readingFromTheFiling();

  print('\n--- Example 3: 🧠 Predict: What If the File Is Missing? ---');
  await example3_predictWhatIfThe();

  print('\n--- Example 4: Streaming a Massive File (`openRead`) ---');
  await example4_streamingAMassiveFile();

  print('\n--- Example 5: Writing a Massive File (`IOSink`) ---');
  await example5_writingAMassiveFile();
}
