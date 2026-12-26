// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 15 — Project : Building a Smart Calculator
// Lesson:  Lesson 110: The Shield: Building Robust Error Handling and Input Validation
// Run:     dart run "Chapter 15 - Project - Building a Smart Calculator/Lesson 110 - The Shield - Building Robust Error Handling and Input Validation.dart"
// ============================================================================

import 'dart:io';

// ----------------------------------------------------------------------------
// Reference Snippet (Superseded by updated version below): 👀 Recognize: The Fail-Fast Input
// ----------------------------------------------------------------------------
// import 'dart:io';
//
// double getNumberFromUser(String prompt) {
//   stdout.write('$prompt ');
//   String? input = stdin.readLineSync();
//
//   // Check whether the user entered anything
//   if (input == null || input.trim().isEmpty) {
//     throw FormatException('Input cannot be empty. A number is required.');
//   }
//
//   // Try to convert the input into a number
//   double? number = double.tryParse(input.trim());
//
//   // Check whether the conversion succeeded
//   if (number == null) {
//     throw FormatException("'$input' is not a valid number.");
//   }
//
//   // Return the number if everything is valid
//   return number;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Superseded by updated version below): Building Custom Alarms (`implements Exception`)
// ----------------------------------------------------------------------------
// // A custom exception for invalid menu choices
// class InvalidChoiceException implements Exception {
//   final String message;
//
//   InvalidChoiceException(this.message);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Superseded by updated version below): Building Custom Alarms (`implements Exception`)
// ----------------------------------------------------------------------------
// int getUserChoice() {
//   // Assume we have already read and converted the input into 'choice'.
//
//   if (choice < 1 || choice > 5) {
//     throw InvalidChoiceException(
//       'Option $choice is out of range (1-5).',
//     );
//   }
//
//   return choice;
// }

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Catching Hierarchy
// ----------------------------------------------------------------------------
void example1_predictTheCatchingHierarchy() {
  while (true) {
    try {
      print('1. Calculate\n2. Exit');

      int choice = getUserChoice();
      // Might throw InvalidChoiceException

      double number = getNumberFromUser('Number:');
      // Might throw FormatException

      double answer = divide(number, 0);
      // Might throw ArgumentError

    } on InvalidChoiceException catch (e) {
      print('🚨 MENU ERROR: ${e.message}');

    } on FormatException catch (e) {
      print('🚨 TYPING ERROR: ${e.message}');

    } catch (e) {
      // Handles other exceptions
      print('🚨 UNKNOWN ERROR: $e');

    } finally {
      print('--- System Reset ---');
    }
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Bulletproof Manager
// ----------------------------------------------------------------------------
// import 'dart:io';
//
// // 1. Our Custom Exception
// class InvalidChoiceException implements Exception {
//   final String message;
//
//   InvalidChoiceException(this.message);
// }
//
// // 2. The Math Engine
// double divide(double a, double b) {
//   if (b == 0) {
//     throw ArgumentError('Cannot divide by zero.');
//   }
//
//   return a / b;
// }
//
// // 3. The Fail-Fast Input Functions
//
// int getUserChoice() {
//   stdout.write('Select option (1-5): ');
//   String? input = stdin.readLineSync();
//
//   if (input == null || input.trim().isEmpty) {
//     throw InvalidChoiceException('Input cannot be empty.');
//   }
//
//   int? choice = int.tryParse(input.trim());
//
//   if (choice == null) {
//     throw InvalidChoiceException('Not a valid number.');
//   }
//
//   if (choice < 1 || choice > 5) {
//     throw InvalidChoiceException('Option $choice is out of range.');
//   }
//
//   return choice;
// }
//
// double getNumberFromUser(String prompt) {
//   stdout.write('$prompt ');
//   String? input = stdin.readLineSync();
//
//   if (input == null || input.trim().isEmpty) {
//     throw FormatException('Empty input.');
//   }
//
//   double? number = double.tryParse(input.trim());
//
//   if (number == null) {
//     throw FormatException("'$input' is not a valid number.");
//   }
//
//   return number;
// }
//
// // Add inside bin/calculator.dart (requires import 'dart:io'; at the top)
// // 4. The Manager
// void main() {
//   print('Welcome to the Bulletproof Calculator!');
//
//   while (true) {
//     // TODO 1: Add a try block around the main operations.
//
//     print('\n1. Add | 2. Subtract | 3. Multiply | 4. Divide | 5. Exit');
//
//     int choice = getUserChoice();
//
//     if (choice == 5) {
//       print('Goodbye!');
//       break;
//     }
//
//     double num1 = getNumberFromUser('First number:');
//     double num2 = getNumberFromUser('Second number:');
//
//     switch (choice) {
//       case 1:
//         print('Result: ${num1 + num2}');
//       case 2:
//         print('Result: ${num1 - num2}');
//       case 3:
//         print('Result: ${num1 * num2}');
//       case 4:
//         print('Result: ${divide(num1, num2)}');
//     }
//
//     // TODO 2: Catch InvalidChoiceException.
//     // Print: MENU ERROR: ${e.message}
//
//     // TODO 3: Catch FormatException.
//     // Print: TYPING ERROR: ${e.message}
//
//     // TODO 4: Add a generic catch block.
//     // Print: SYSTEM ERROR: $e
//
//     // TODO 5: Add a finally block.
//     // Ask the user to press Enter, then pause using stdin.readLineSync().
//   }
// }

// ----------------------------------------------------------------------------
// Shared Declarations: ✍️ Write & Modify: The Bulletproof Manager (Starter Helper Declarations)
// ----------------------------------------------------------------------------
// 1. Our Custom Exception
class InvalidChoiceException implements Exception {
  final String message;

  InvalidChoiceException(this.message);
}

// 2. The Math Engine
double divide(double a, double b) {
  if (b == 0) {
    throw ArgumentError('Cannot divide by zero.');
  }

  return a / b;
}

// 3. The Fail-Fast Input Functions

int getUserChoice() {
  stdout.write('Select option (1-5): ');
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    throw InvalidChoiceException('Input cannot be empty.');
  }

  int? choice = int.tryParse(input.trim());

  if (choice == null) {
    throw InvalidChoiceException('Not a valid number.');
  }

  if (choice < 1 || choice > 5) {
    throw InvalidChoiceException('Option $choice is out of range.');
  }

  return choice;
}

double getNumberFromUser(String prompt) {
  stdout.write('$prompt ');
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    throw FormatException('Empty input.');
  }

  double? number = double.tryParse(input.trim());

  if (number == null) {
    throw FormatException("'$input' is not a valid number.");
  }

  return number;
}

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
void example2_checkYourAnswerSolution() {
  print('Welcome to the Bulletproof Calculator!');

  while (true) {
    // 1. The Danger Zone
    try {
      print('\n1. Add | 2. Subtract | 3. Multiply | 4. Divide | 5. Exit');

      int choice = getUserChoice();

      if (choice == 5) {
        print('Goodbye!');
        break;
      }

      double num1 = getNumberFromUser('First number:');
      double num2 = getNumberFromUser('Second number:');

      switch (choice) {
        case 1:
          print('Result: ${num1 + num2}');
        case 2:
          print('Result: ${num1 - num2}');
        case 3:
          print('Result: ${num1 * num2}');
        case 4:
          print('Result: ${divide(num1, num2)}');
      }

    // 2, 3, and 4: The Safety Nets
    } on InvalidChoiceException catch (e) {
      print('🚨 MENU ERROR: ${e.message}');

    } on FormatException catch (e) {
      print('🚨 TYPING ERROR: ${e.message}');

    } catch (e) {
      print('🚨 SYSTEM ERROR: $e');

    // 5. The Cleanup Crew
    } finally {
      stdout.write('\nPress Enter to continue...');
      stdin.readLineSync();
    }
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 110: The Shield: Building Robust Error Handling and Input Validation');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Catching Hierarchy ---');
  example1_predictTheCatchingHierarchy();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example2_checkYourAnswerSolution();
}
