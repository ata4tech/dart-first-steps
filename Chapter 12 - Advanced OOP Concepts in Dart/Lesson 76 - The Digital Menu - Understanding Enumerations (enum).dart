// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 12 — Advanced OOP Concepts in Dart
// Lesson:  Lesson 76: The Digital Menu: Understanding Enumerations (`enum`)
// Run:     dart run "Chapter 12 - Advanced OOP Concepts in Dart/Lesson 76 - The Digital Menu - Understanding Enumerations (enum).dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lesson 76: The Digital Menu: Understanding Enumerations (`enum`)
// ----------------------------------------------------------------------------
// String chosenPet = 'dog'; // Value entered by the user

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Building an Enum
// ----------------------------------------------------------------------------
// 1. Create the menu of available choices
enum AnimalType {
  dog,
  cat,
  bird
}

void example1_recognizeBuildingAnEnum() {
  // 2. Choose an option from the menu
  AnimalType myPet = AnimalType.cat;

  print('You adopted a $myPet!');
  // Output: You adopted a AnimalType.cat!
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: Building an Enum
// ----------------------------------------------------------------------------
// AnimalType myPet = AnimalType.cat;

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: INVALID_ASSIGNMENT)): The Compiler's Protection
// ----------------------------------------------------------------------------
// void main() {
//   // Error: A String cannot be assigned to AnimalType
//   AnimalType hackerPet = 'Dragon';
//
//   // Error: dragon is not one of the defined choices
//   AnimalType weirdPet = AnimalType.dragon;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 1. `.name` (The Clean Text)
// ----------------------------------------------------------------------------
// AnimalType.cat

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 1. `.name` (The Clean Text)
// ----------------------------------------------------------------------------
// print('You adopted a ${myPet.name}!');
// // Output: You adopted a cat!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 2. `.index` (The Position Number)
// ----------------------------------------------------------------------------
// print('Dog ID: ${AnimalType.dog.index}');
// // Output: Dog ID: 0

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 3. `.values` (The Entire Menu)
// ----------------------------------------------------------------------------
// for (AnimalType option in AnimalType.values) {
//   print('- ${option.name}');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 🧠 Predict: The `switch` Statement Safety Net
// ----------------------------------------------------------------------------
// enum ConnectionState {
//   connecting,
//   connected,
//   disconnected
// }
//
// void handleConnection(ConnectionState state) {
//   switch (state) {
//     case ConnectionState.connecting:
//       print('Loading...');
//
//     case ConnectionState.connected:
//       print('Welcome back!');
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 🧠 Predict: The `switch` Statement Safety Net
// ----------------------------------------------------------------------------
// void handleConnection(ConnectionState state) {
//   switch (state) {
//     case ConnectionState.connecting:
//       print('Loading...');
//
//     case ConnectionState.connected:
//       print('Welcome back!');
//
//     case ConnectionState.disconnected:
//       print('Connection lost!');
//   }
// }

// ----------------------------------------------------------------------------
// Example 2: Advanced Power: Enhanced Enums (Dart 2.17+)
// ----------------------------------------------------------------------------
enum Priority {
  // 1. The available choices and their values
  low(1),
  medium(5),
  high(10);

  // 2. A property to store the priority weight
  final int weight;

  // 3. A constructor to assign the weight
  const Priority(this.weight);

  // 4. A method to check whether the priority is urgent
  bool isUrgent() => weight >= 8;
}

void example2_advancedPowerEnhancedEnums() {
  Priority currentTask = Priority.high;

  print('Task Priority: ${currentTask.name}');
  print('Secret Weight: ${currentTask.weight}');
  print('Is it urgent?: ${currentTask.isUrgent()}');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Traffic Light System
// ----------------------------------------------------------------------------
// // TODO 1: Create an Enhanced Enum named TrafficLight
// enum TrafficLight {
//   // TODO 2: Add three choices:
//   // red (60 seconds), yellow (5 seconds), and green (45 seconds).
//
//   // TODO 3: Create a final int property named 'duration'
//
//   // TODO 4: Create a const constructor to assign the duration
//
// }
//
// void main() {
//   print('=== INTERSECTION AI ===');
//
//   // TODO 5: Create a variable named 'currentLight'
//   // and assign TrafficLight.red to it.
//
//   // TODO 6: Print the light's name and duration.
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer
// ----------------------------------------------------------------------------
enum TrafficLight {
  red(60),
  yellow(5),
  green(45);
  final int duration;
  const TrafficLight(this.duration);
}

void example3_checkYourAnswerSolution() {
  print('=== INTERSECTION AI ===');
  TrafficLight currentLight = TrafficLight.red;

  print(
    'The ${currentLight.name} light will last for '
    '${currentLight.duration} seconds.'
  );
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 76: The Digital Menu: Understanding Enumerations (`enum`)');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Building an Enum ---');
  example1_recognizeBuildingAnEnum();

  print('\n--- Example 2: Advanced Power: Enhanced Enums (Dart 2.17+) ---');
  example2_advancedPowerEnhancedEnums();

  print('\n--- Exercise Solution: Check Your Answer ---');
  example3_checkYourAnswerSolution();
}
