// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 9 — Encapsulation: Protecting Data in Dart
// Lesson:  Lesson 59: The High-Speed Code Chute: Understanding Arrow Functions
// Run:     dart run "Chapter 9- Encapsulation – Protecting Data in Dart/Lesson 59 - The High-Speed Code Chute - Understanding Arrow Functions.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 👀 Recognize: Shrinking the Code
// ----------------------------------------------------------------------------
// class SpaceFighter {
//   int basePower = 50;
//
//   // The Full Kitchen Method (Standard)
//   int calculateDamage(int multiplier) {
//     return basePower * multiplier;
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 👀 Recognize: Shrinking the Code
// ----------------------------------------------------------------------------
// class SpaceFighter {
//   int basePower = 50;
//
//   // The Vending Machine (Arrow Function)
//   int calculateDamage(int multiplier) => basePower * multiplier;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 👀 Recognize: Shrinking the Code
// ----------------------------------------------------------------------------
// int calculateDamage(int multiplier) => basePower * multiplier;

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Void Action
// ----------------------------------------------------------------------------
class RobotGuide {
  String robotName = 'Atlas';

  // A simple action using an arrow function
  void sayHello(String guestName) =>
      print('Welcome to the facility, $guestName! I am $robotName.');
}

void example1_predictTheVoidAction() {
  RobotGuide guide = RobotGuide();
  guide.sayHello('Maryam');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Rule of One: When to Use an Arrow
// ----------------------------------------------------------------------------
// // Invalid Dart syntax!
// String checkSpeed(int speed) =>
//     if (speed > 100) return 'Too fast!';

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Rule of One: When to Use an Arrow
// ----------------------------------------------------------------------------
// String checkSpeed(int speed) {
//   if (speed > 100) {
//     return 'Too fast!';
//   } else {
//     return 'Safe speed.';
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Three Excellent Uses for Arrows
// ----------------------------------------------------------------------------
// class Hero {
//   String firstName = 'Arthur';
//   String title = 'The Brave';
//   int health = 100;
//
//   // 1. Text Formatting: Build a full name
//   String getFullName() => '$firstName $title';
//
//   // 2. Boolean Checks: Check whether the hero is defeated
//   bool isDefeated() => health <= 0;
//
//   // 3. Quick Actions: Print a message
//   void levelUp() => print('$firstName leveled up!');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Space Station Calculator
// ----------------------------------------------------------------------------
// class SpaceStation {
//   int oxygenTanks = 10;
//   int crewMembers = 5;
//
//   // TODO 1: Convert this to an arrow function!
//   int calculateTotalOxygen() {
//     return oxygenTanks * 100;
//   }
//
//   // TODO 2: Convert this to an arrow function!
//   bool hasEnoughOxygen() {
//     return oxygenTanks >= crewMembers;
//   }
//
//   // TODO 3: Convert this to an arrow function!
//   void soundAlarm() {
//     print('WARNING: Oxygen levels critical!');
//   }
// }
//
// void main() {
//   SpaceStation station = SpaceStation();
//
//   print('Total Oxygen: ${station.calculateTotalOxygen()} Liters');
//
//   if (station.hasEnoughOxygen()) {
//     print('Crew is safe.');
//   } else {
//     station.soundAlarm();
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Step 1: Modify the Code
// ----------------------------------------------------------------------------
// int calculateTotalOxygen() => oxygenTanks * 100;

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 59: The High-Speed Code Chute: Understanding Arrow Functions');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Void Action ---');
  example1_predictTheVoidAction();
}
