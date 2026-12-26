// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 15 — Project : Building a Smart Calculator
// Lesson:  Lesson 112: The Audit Log: Tracking Calculation History with Collections
// Run:     dart run "Chapter 15 - Project - Building a Smart Calculator/Lesson 112 - The Audit Log - Tracking Calculation History with Collections.dart"
// ============================================================================

import 'dart:io';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Using a List for History
// ----------------------------------------------------------------------------
// String math1 = '5 + 5 = 10';
// String math2 = '10 * 2 = 20';
// String math3 = '100 / 4 = 25';

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Filing Cabinet
// ----------------------------------------------------------------------------
void example1_recognizeTheFilingCabinet() {
  // Create an empty List that can hold Strings
  List<String> auditLog = [];

  // Add two calculations to the List
  auditLog.add('5 + 5 = 10');
  auditLog.add('20 / 2 = 10');

  print(auditLog);
}

// ----------------------------------------------------------------------------
// Example 2: Navigating the Drawers (Indexes)
// ----------------------------------------------------------------------------
void example2_navigatingTheDrawersIndexes() {
  List<String> auditLog = [
    '5 + 5 = 10',
    '20 / 2 = 10',
    '100 / 4 = 25'
  ];

  print(auditLog[0]);
  print(auditLog[2]);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The `insert()` and `removeLast()` Tricks
// ----------------------------------------------------------------------------
// auditLog.insert(0, 'New Math!');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Keeping the List Under Control
// ----------------------------------------------------------------------------
// if (auditLog.length > 10) {
//   auditLog.removeLast();
// }

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: The Bounded Log
// ----------------------------------------------------------------------------
void example3_predictTheBoundedLog() {
  List<String> log = ['Old Math 1', 'Old Math 2'];

  // Insert the newest calculation at the beginning
  log.insert(0, 'New Math!');

  // Remove the oldest item if the List has more than 2 items
  if (log.length > 2) {
    log.removeLast();
  }

  print(log);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Timestamps (`DateTime.now`)
// ----------------------------------------------------------------------------
// String time = DateTime.now().toString();
// print(time);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Timestamps (`DateTime.now`)
// ----------------------------------------------------------------------------
// String time = DateTime.now().toString().split('.')[0];
//
// print(time);

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Audit Log Core
// ----------------------------------------------------------------------------
// import 'dart:io';
//
// // --- THE AUDIT LOG ---
//
// // TODO 1: Create a private List<String> named '_history'
// // and initialize it as an empty List.
//
// // TODO 2: Create a constant integer named '_maxHistory'
// // and set its value to 10.
//
//
//
// // TODO 3: Create the 'addToHistory' function.
// // It should receive a String named 'equation'.
// void addToHistory(String equation) {
//   // TODO 4: Get the current timestamp.
//   // Use DateTime.now().toString().split('.')[0]
//
//
//   // TODO 5: Use _history.insert(0, ...) to add
//   // '[$time] $equation' at the beginning of the List.
//
//
//   // TODO 6: If _history.length is greater than _maxHistory,
//   // remove the last item.
//
//
// }
//
// // TODO 7: Create the 'displayHistory' function.
// void displayHistory() {
//   if (_history.isEmpty) {
//     print('History is empty!');
//     return;
//   }
//
//   print('\n--- AUDIT LOG ---');
//
//   // Use a for loop to move through the List.
//   for (int i = 0; i < _history.length; i++) {
//     // Add 1 so the displayed numbers start at 1 instead of 0.
//     print('${i + 1}. ${_history[i]}');
//   }
// }
//
// // --- THE MANAGER ---
// // (Assume add, subtract, etc. are here)
//
// void main() {
//   while (true) {
//     print('\n1. Add | 2. Show History | 3. Exit');
//     stdout.write('Choice: ');
//
//     String choice = stdin.readLineSync()?.trim() ?? '';
//
//     if (choice == '3') break;
//
//     if (choice == '2') {
//       // TODO 8: Call displayHistory()
//
//
//       continue;
//     }
//
//     if (choice == '1') {
//       stdout.write('First num: ');
//       double n1 = double.parse(stdin.readLineSync()!);
//
//       stdout.write('Second num: ');
//       double n2 = double.parse(stdin.readLineSync()!);
//
//       double ans = n1 + n2;
//       print('Result: $ans');
//
//       // TODO 9: Call addToHistory().
//       // Pass '$n1 + $n2 = $ans' as the argument.
//
//
//     }
//   }
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
// 1 & 2. Create the private List and its size limit
List<String> _history = [];

const int _maxHistory = 10;

// 3. Save a calculation in the history
void addToHistory(String equation) {
  // 4. Get the current timestamp
  String time = DateTime.now().toString().split('.')[0];

  // 5. Insert the newest calculation at the beginning
  _history.insert(0, '[$time] $equation');

  // 6. Remove the oldest calculation if the limit is exceeded
  if (_history.length > _maxHistory) {
    _history.removeLast();
  }
}

// 7. Display the saved calculations
void displayHistory() {
  if (_history.isEmpty) {
    print('History is empty!');
    return;
  }

  print('\n--- AUDIT LOG ---');

  for (int i = 0; i < _history.length; i++) {
    print('${i + 1}. ${_history[i]}');
  }
}

void example4_checkYourAnswerSolution() {
  while (true) {
    print('\n1. Add | 2. Show History | 3. Exit');
    stdout.write('Choice: ');

    String choice = stdin.readLineSync()?.trim() ?? '';

    if (choice == '3') break;

    if (choice == '2') {
      // 8. Display the history
      displayHistory();
      continue;
    }

    if (choice == '1') {
      stdout.write('First num: ');
      double n1 = double.parse(stdin.readLineSync()!);

      stdout.write('Second num: ');
      double n2 = double.parse(stdin.readLineSync()!);

      double ans = n1 + n2;
      print('Result: $ans');

      // 9. Save the calculation
      addToHistory('$n1 + $n2 = $ans');
    }
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 112: The Audit Log: Tracking Calculation History with Collections');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Filing Cabinet ---');
  example1_recognizeTheFilingCabinet();

  print('\n--- Example 2: Navigating the Drawers (Indexes) ---');
  example2_navigatingTheDrawersIndexes();

  print('\n--- Example 3: 🧠 Predict: The Bounded Log ---');
  example3_predictTheBoundedLog();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example4_checkYourAnswerSolution();
}
