// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 15 — Project : Building a Smart Calculator
// Lesson:  Lesson 114: Persistent Storage: Saving and Restoring Calculator Data
// Run:     dart run "Chapter 15 - Project - Building a Smart Calculator/Lesson 114 - Persistent Storage - Saving and Restoring Calculator Data.dart"
// ============================================================================

import 'dart:io';

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Writing to a File
// ----------------------------------------------------------------------------
Future<void> example1_recognizeWritingToA() async {
  // 1. Create a File object
  File memFile = File('memory.txt');

  // 2. Write a value into the file
  await memFile.writeAsString('99.5');

  print('Memory saved to disk!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): 👀 Recognize: Writing to a File
// ----------------------------------------------------------------------------
// void main() async {

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Factory Assembly Line
// ----------------------------------------------------------------------------
class Calculator {
  // 1. A private constructor
  Calculator._internal();

  // 2. An asynchronous factory method
  static Future<Calculator> create() async {
    // A. Create a new Calculator object
    Calculator newApp = Calculator._internal();

    // B. Load its saved data and wait for the operation to finish
    await newApp._loadDataFromDisk();

    // C. Return the fully initialized calculator
    return newApp;
  }

  Future<void> _loadDataFromDisk() async {
    // Pretend we are reading files here...
    await Future.delayed(Duration(seconds: 1));
    print('Data loaded from disk!');
  }
}

Future<void> example2_predictTheFactoryAssembly() async {
  print('Starting the calculator factory...');

  Calculator app = await Calculator.create();

  print('Calculator is ready!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Factory Assembly Line
// ----------------------------------------------------------------------------
// Calculator app = await Calculator.create();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Reading and Writing the Audit Log
// ----------------------------------------------------------------------------
// List<String> history = [
//   '1 + 1 = 2',
//   '5 * 5 = 25'
// ];

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: UNDEFINED_IDENTIFIER)): Saving the List
// ----------------------------------------------------------------------------
// Future<void> _saveHistory() async {
//   File histFile = File('history.txt');
//
//   // Combine all history items into one string
//   // with each item on a separate line
//   await histFile.writeAsString(_history.join('\n'));
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Saving the List
// ----------------------------------------------------------------------------
// [
//   '1 + 1 = 2',
//   '5 * 5 = 25'
// ]

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Loading the List
// ----------------------------------------------------------------------------
// Future<void> _loadHistory() async {
//   File histFile = File('history.txt');
//
//   // Check whether the file exists
//   if (await histFile.exists()) {
//     // Read the file as a list of strings
//     List<String> savedLines = await histFile.readAsLines();
//
//     // Restore the saved history
//     _history.clear();
//     _history.addAll(savedLines);
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Immortal Calculator
// ----------------------------------------------------------------------------
// import 'dart:io';
//
// // --- THE MEMORY FORTRESS ---
// class MemoryManager {
//   double _value = 0.0;
//   bool _isEmpty = true;
//
//   String get status => _isEmpty ? '[Empty]' : _value.toString();
//
//   void store(double val) {
//     _value = val;
//     _isEmpty = false;
//   }
//
//   void clear() {
//     _value = 0.0;
//     _isEmpty = true;
//   }
//
//   double recall() {
//     if (_isEmpty) {
//       throw StateError('Memory is empty!');
//     }
//
//     return _value;
//   }
// }
//
// // --- THE CALCULATOR CLASS ---
// class Calculator {
//   final MemoryManager _memory = MemoryManager();
//   final List<String> _history = [];
//   static const int _maxHistory = 10;
//
//   // --- PERSISTENT STORAGE METHODS ---
//
//   // TODO 1: Create a private async method called '_saveMemory'.
//   // Write _memory.status to a file named 'memory.txt'.
//
//
//   // TODO 2: Create a private async method called '_saveHistory'.
//   // Write _history.join('\n') to a file named 'history.txt'.
//
//
//   // TODO 3: Create a private async method called '_loadData'.
//   // Check whether 'memory.txt' exists.
//   // If it does, read its contents.
//   // If the text is not '[Empty]', use double.tryParse()
//   // to convert it into a double.
//   // If conversion succeeds, store the value in _memory.
//   //
//   // Then check whether 'history.txt' exists.
//   // If it does, use readAsLines() to load its contents
//   // and add the saved lines to _history.
//
//
//   // --- THE ASYNC FACTORY ---
//
//   // TODO 4: Create the private constructor:
//   // Calculator._internal();
//
//
//   // TODO 5: Create the static async 'create()' factory.
//   // Create a Calculator object using Calculator._internal().
//   // Await its _loadData() method.
//   // Then return the Calculator object.
//
//
//   // --- THE LOGIC ---
//
//   Future<void> _addToHistory(String eq) async {
//     _history.insert(0, eq);
//
//     if (_history.length > _maxHistory) {
//       _history.removeLast();
//     }
//
//     // TODO 6: Await _saveHistory() to save the updated list.
//   }
//
//   Future<void> run() async {
//     print('Welcome to the Immortal Calculator!');
//     print('Loaded Memory: ${_memory.status}');
//     print('Loaded History: ${_history.length} items');
//
//     // Imagine the interactive menu loop is here...
//
//     // Example calculation
//     double ans = 5 + 5;
//
//     await _addToHistory('5 + 5 = $ans');
//
//     _memory.store(ans);
//
//     // TODO 7: Await _saveMemory() to save the updated memory.
//   }
// }
//
// // --- THE MANAGER ---
// void main() async {
//   // TODO 8: Create the calculator using Calculator.create().
//   // Wait for it to finish loading.
//   // Then call and await myApp.run().
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
class MemoryManager {
  double _value = 0.0;
  bool _isEmpty = true;

  String get status => _isEmpty ? '[Empty]' : _value.toString();

  void store(double val) {
    _value = val;
    _isEmpty = false;
  }

  void clear() {
    _value = 0.0;
    _isEmpty = true;
  }

  double recall() {
    if (_isEmpty) {
      throw StateError('Memory is empty!');
    }

    return _value;
  }
}

class CalculatorEx3 {
  final MemoryManager _memory = MemoryManager();
  final List<String> _history = [];
  static const int _maxHistory = 10;

  // 1. Save Memory
  Future<void> _saveMemory() async {
    await File('memory.txt').writeAsString(_memory.status);
  }

  // 2. Save History
  Future<void> _saveHistory() async {
    await File('history.txt').writeAsString(_history.join('\n'));
  }

  // 3. Load Saved Data
  Future<void> _loadData() async {
    // Load memory
    File memFile = File('memory.txt');

    if (await memFile.exists()) {
      String memStr = await memFile.readAsString();

      if (memStr != '[Empty]') {
        double? savedValue = double.tryParse(memStr);

        if (savedValue != null) {
          _memory.store(savedValue);
        }
      }
    }

    // Load history
    File histFile = File('history.txt');

    if (await histFile.exists()) {
      List<String> lines = await histFile.readAsLines();

      _history.clear();
      _history.addAll(lines);
    }
  }

  // 4. Private Constructor
  CalculatorEx3._internal();

  // 5. Asynchronous Factory
  static Future<CalculatorEx3> create() async {
    CalculatorEx3 calc = CalculatorEx3._internal();

    await calc._loadData();

    return calc;
  }

  // 6. Save History Whenever It Changes
  Future<void> _addToHistory(String eq) async {
    _history.insert(0, eq);

    if (_history.length > _maxHistory) {
      _history.removeLast();
    }

    await _saveHistory();
  }

  // 7. Save Memory Whenever It Changes
  Future<void> run() async {
    print('Welcome to the Immortal Calculator!');
    print('Loaded Memory: ${_memory.status}');
    print('Loaded History: ${_history.length} items');

    // Example calculation
    double ans = 5 + 5;

    await _addToHistory('5 + 5 = $ans');

    _memory.store(ans);

    await _saveMemory();
  }
}

Future<void> example3_checkYourAnswerSolution() async {
  CalculatorEx3 myApp = await CalculatorEx3.create();

  await myApp.run();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 1. Saving the Memory
// ----------------------------------------------------------------------------
// await File('memory.txt').writeAsString(_memory.status);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 2. Restoring the Memory
// ----------------------------------------------------------------------------
// double? savedValue = double.tryParse(memStr);
//
// if (savedValue != null) {
//   _memory.store(savedValue);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 3. Saving the History
// ----------------------------------------------------------------------------
// await File('history.txt').writeAsString(_history.join('\n'));

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 4. Loading the History
// ----------------------------------------------------------------------------
// List<String> lines = await histFile.readAsLines();
// _history.addAll(lines);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 5. Waiting for the Calculator to Initialize
// ----------------------------------------------------------------------------
// Calculator myApp = await Calculator.create();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 6. Saving Changes Automatically
// ----------------------------------------------------------------------------
// await _saveHistory();
// await _saveMemory();

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 114: Persistent Storage: Saving and Restoring Calculator Data');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Writing to a File ---');
  await example1_recognizeWritingToA();

  print('\n--- Example 2: 🧠 Predict: The Factory Assembly Line ---');
  await example2_predictTheFactoryAssembly();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  await example3_checkYourAnswerSolution();
}
