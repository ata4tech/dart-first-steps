// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 15 — Project : Building a Smart Calculator
// Lesson:  Lesson 109: The Dashboard: Creating Interactive Menus and Bringing Your Calculator to Life
// Run:     dart run "Chapter 15 - Project - Building a Smart Calculator/Lesson 109 - The Dashboard - Creating Interactive Menus and Bringing Your Calculator to Life.dart"
// ============================================================================

import 'dart:io';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Giving Dart Ears and a Mouth (`dart:io`)
// ----------------------------------------------------------------------------
// import 'dart:io';

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Interactive Prompt
// ----------------------------------------------------------------------------
void example1_recognizeTheInteractivePrompt() {
  // 1. The program asks a question
  stdout.write('Enter your name: ');

  // 2. Wait for the user to type an answer
  String? userInput = stdin.readLineSync();

  // 3. Display a response
  print('Hello, $userInput! Welcome to the Smart Calculator.');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Superseded by updated version below): The Menu Function
// ----------------------------------------------------------------------------
// /// Displays the main calculator menu.
// void displayMenu() {
//   print('\n' + List.filled(40, '=').join());
//   print('          SMART CALCULATOR');
//   print(List.filled(40, '=').join());
//   print('1. Add');
//   print('2. Subtract');
//   print('3. Multiply');
//   print('4. Divide');
//   print('5. Exit');
//   print(List.filled(40, '=').join());
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Menu Function
// ----------------------------------------------------------------------------
// displayMenu();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Infinite Loop (`while (true)`)
// ----------------------------------------------------------------------------
// while (true) {
//   // Instructions to repeat
// }

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Racetrack
// ----------------------------------------------------------------------------
void example2_predictTheRacetrack() {
  // Keep repeating these instructions
  while (true) {
    print('1. Calculate\n2. Exit');
    stdout.write('Select option: ');

    String? choice = stdin.readLineSync();

    if (choice == '2') {
      print('Shutting down...');
      break; // Exit the loop
    } else {
      print('Calculating...\n');
    }
  }

  print('Program closed successfully.');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Racetrack
// ----------------------------------------------------------------------------
// Calculating...

// ----------------------------------------------------------------------------
// Reference Snippet (Superseded by updated version below): The Input Validation Helpers
// ----------------------------------------------------------------------------
// /// Safely gets the user's menu choice (1 to 5).
// int getUserChoice() {
//   while (true) {
//     stdout.write('Please select an option (1-5): ');
//     String? input = stdin.readLineSync();
//
//     // Check whether the input is empty or unavailable
//     if (input == null || input.trim().isEmpty) {
//       print('Input cannot be empty. Please enter a number from 1 to 5.\n');
//       continue;
//     }
//
//     // Try to convert the input into an integer
//     int? choice = int.tryParse(input.trim());
//
//     // Check whether the choice is between 1 and 5
//     if (choice != null && choice >= 1 && choice <= 5) {
//       return choice;
//     }
//
//     print('Invalid choice. Please enter a valid number between 1 and 5.\n');
//   }
// }
//
// /// Safely gets a valid number from the user.
// double getNumberFromUser(String prompt) {
//   while (true) {
//     stdout.write('$prompt ');
//     String? input = stdin.readLineSync();
//
//     if (input == null || input.trim().isEmpty) {
//       print('Input cannot be empty. Please enter a valid number.\n');
//       continue;
//     }
//
//     // Try to convert the input into a double
//     double? number = double.tryParse(input.trim());
//
//     if (number != null) {
//       return number;
//     }
//
//     print('Invalid number. Please enter a valid decimal or whole number.\n');
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: Assemble the Smart Calculator
// ----------------------------------------------------------------------------
// import 'dart:io';
//
// // --- THE SCIENTIST (Math Engine) ---
//
// double add(double a, double b) => a + b;
//
// double subtract(double a, double b) => a - b;
//
// double multiply(double a, double b) => a * b;
//
// double divide(double a, double b) {
//   if (b == 0) {
//     throw ArgumentError('Division by zero is not allowed.');
//   }
//
//   return a / b;
// }
//
// // --- THE DESIGNER (UI Display) ---
//
// void displayMenu() {
//   print('\n' + List.filled(40, '=').join());
//   print('          SMART CALCULATOR');
//   print(List.filled(40, '=').join());
//   print('1. Add');
//   print('2. Subtract');
//   print('3. Multiply');
//   print('4. Divide');
//   print('5. Exit');
//   print(List.filled(40, '=').join());
// }
//
// // --- THE BOUNCERS (Input Validation) ---
//
// int getUserChoice() {
//   while (true) {
//     stdout.write('Please select an option (1-5): ');
//     String? input = stdin.readLineSync();
//
//     if (input == null || input.trim().isEmpty) {
//       print('Input cannot be empty. Please enter a number from 1 to 5.\n');
//       continue;
//     }
//
//     int? choice = int.tryParse(input.trim());
//
//     if (choice != null && choice >= 1 && choice <= 5) {
//       return choice;
//     }
//
//     print('Invalid choice. Please enter a number between 1 and 5.\n');
//   }
// }
//
// double getNumberFromUser(String prompt) {
//   while (true) {
//     stdout.write('$prompt ');
//     String? input = stdin.readLineSync();
//
//     if (input == null || input.trim().isEmpty) {
//       print('Input cannot be empty. Please enter a valid number.\n');
//       continue;
//     }
//
//     double? number = double.tryParse(input.trim());
//
//     if (number != null) {
//       return number;
//     }
//
//     print('Invalid number. Please enter a valid number.\n');
//   }
// }
//
// // --- THE MANAGER (Main Program Loop) ---
//
// void main() {
//   print('Welcome to the Interactive Smart Calculator!');
//
//   while (true) {
//     displayMenu();
//     int choice = getUserChoice();
//
//     // TODO 1: If choice is 5, display a goodbye message
//     // and use break to exit the loop.
//
//
//     // TODO 2: Get the first number and store it in a
//     // double variable named num1.
//     // Use the prompt: 'Enter your first number:'
//
//
//     // TODO 3: Get the second number and store it in a
//     // double variable named num2.
//     // Use the prompt: 'Enter your second number:'
//
//
//     try {
//       double result = 0;
//
//       // TODO 4: Write a switch statement using choice.
//       //
//       // case 1: Add the numbers.
//       // case 2: Subtract the numbers.
//       // case 3: Multiply the numbers.
//       // case 4: Divide the numbers.
//       //
//       // Print the calculation and its result in each case.
//
//     } catch (error) {
//       print('\n[EXECUTION ERROR]: $error');
//     }
//
//     // Pause so the user can read the result
//     stdout.write('\nPress Enter to continue...');
//     stdin.readLineSync();
//   }
// }

// ----------------------------------------------------------------------------
// Shared Declarations: ✍️ Write & Modify: Assemble the Smart Calculator (Starter Helper Declarations)
// ----------------------------------------------------------------------------
// --- THE SCIENTIST (Math Engine) ---

double add(double a, double b) => a + b;

double subtract(double a, double b) => a - b;

double multiply(double a, double b) => a * b;

double divide(double a, double b) {
  if (b == 0) {
    throw ArgumentError('Division by zero is not allowed.');
  }

  return a / b;
}

// --- THE DESIGNER (UI Display) ---

void displayMenu() {
  print('\n' + List.filled(40, '=').join());
  print('          SMART CALCULATOR');
  print(List.filled(40, '=').join());
  print('1. Add');
  print('2. Subtract');
  print('3. Multiply');
  print('4. Divide');
  print('5. Exit');
  print(List.filled(40, '=').join());
}

// --- THE BOUNCERS (Input Validation) ---

int getUserChoice() {
  while (true) {
    stdout.write('Please select an option (1-5): ');
    String? input = stdin.readLineSync();

    if (input == null || input.trim().isEmpty) {
      print('Input cannot be empty. Please enter a number from 1 to 5.\n');
      continue;
    }

    int? choice = int.tryParse(input.trim());

    if (choice != null && choice >= 1 && choice <= 5) {
      return choice;
    }

    print('Invalid choice. Please enter a number between 1 and 5.\n');
  }
}

double getNumberFromUser(String prompt) {
  while (true) {
    stdout.write('$prompt ');
    String? input = stdin.readLineSync();

    if (input == null || input.trim().isEmpty) {
      print('Input cannot be empty. Please enter a valid number.\n');
      continue;
    }

    double? number = double.tryParse(input.trim());

    if (number != null) {
      return number;
    }

    print('Invalid number. Please enter a valid number.\n');
  }
}

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
void example3_checkYourAnswerSolution() {
  print('Welcome to the Interactive Smart Calculator!');

  while (true) {
    displayMenu();
    int choice = getUserChoice();

    // 1. The Exit Hatch
    if (choice == 5) {
      print('\nThank you for using Smart Calculator. Goodbye!\n');
      break;
    }

    // 2 & 3. Getting the Numbers
    double num1 = getNumberFromUser('Enter your first number:');
    double num2 = getNumberFromUser('Enter your second number:');

    try {
      double result = 0;

      // 4. Choosing the Calculation
      switch (choice) {
        case 1:
          result = add(num1, num2);
          print('\nResult: $num1 + $num2 = $result');
        case 2:
          result = subtract(num1, num2);
          print('\nResult: $num1 - $num2 = $result');
        case 3:
          result = multiply(num1, num2);
          print('\nResult: $num1 * $num2 = $result');
        case 4:
          result = divide(num1, num2);
          print('\nResult: $num1 / $num2 = $result');
        default:
          print('Unrecognized operation.');
      }
    } catch (error) {
      print('\n[EXECUTION ERROR]: $error');
    }

    // Wait before showing the menu again
    stdout.write('\nPress Enter to continue...');
    stdin.readLineSync();
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 109: The Dashboard: Creating Interactive Menus and Bringing Your Calculator to Life');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Interactive Prompt ---');
  example1_recognizeTheInteractivePrompt();

  print('\n--- Example 2: 🧠 Predict: The Racetrack ---');
  example2_predictTheRacetrack();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example3_checkYourAnswerSolution();
}
