// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 12 — Advanced OOP Concepts in Dart
// Lesson:  Lesson 72: The Copy-and-Combine Superpower: Understanding Mixins
// Run:     dart run "Chapter 12 - Advanced OOP Concepts in Dart/Lesson 72 - The Copy-and-Combine Superpower - Understanding Mixins.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 👀 Recognize: Building Reusable Abilities
// ----------------------------------------------------------------------------
// // Ability 1: Walking
// mixin Walker {
//   void walk() {
//     print("Walking along confidently!");
//   }
// }
// // Ability 2: Swimming
// mixin Swimmer {
//   void swim() {
//     print("Gliding through the cold water!");
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): 👀 Recognize: Building Reusable Abilities
// ----------------------------------------------------------------------------
// class Animal {
//   String name;
//   Animal(this.name);
// }
//
// // The Duck inherits from Animal and gets two abilities!
// class Duck extends Animal with Walker, Swimmer {
//   Duck(super.name);
// }
// // The Fish inherits from Animal and gets one ability!
// class Fish extends Animal with Swimmer {
//   Fish(super.name);
// }
//
// void main() {
//   Duck daffy = Duck("Daffy");
//   Fish nemo = Fish("Nemo");
//
//   daffy.walk();
//   daffy.swim();
//
//   nemo.swim();
//   // Error! Fish does not have the Walker mixin.
//   // nemo.walk();
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: Restricting a Superpower with `on`
// ----------------------------------------------------------------------------
// print("$name is flying!");

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 🧠 Predict: Restricting a Superpower with `on`
// ----------------------------------------------------------------------------
// class Bird {
//   String name;
//   Bird(this.name);
// }
//
// // This mixin can only be used by Bird classes and their subclasses.
// mixin Flyer on Bird {
//   void fly() {
//     print("$name flaps its wings and takes off!");
//   }
// }
// class Airplane with Flyer {
//   // Empty!
// }

// ----------------------------------------------------------------------------
// Example 1: The Abstract Contract: Asking Classes to Provide Information
// ----------------------------------------------------------------------------
mixin Driver {
  // The class using this mixin must provide this value.
  double get topSpeed;

  // The reusable method!
  void drive() {
    print("Driving down the highway at $topSpeed mph!");
  }
}

// The SportsCar adds the Driver mixin.
class SportsCar with Driver {
  // Provide the required topSpeed value.
  @override
  double get topSpeed => 150.0;
}

void example1_theAbstractContractAsking() {
  SportsCar ferrari = SportsCar();
  ferrari.drive();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Abstract Contract: Asking Classes to Provide Information
// ----------------------------------------------------------------------------
// double get topSpeed;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Abstract Contract: Asking Classes to Provide Information
// ----------------------------------------------------------------------------
// @override
// double get topSpeed => 150.0;

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Amphibious Vehicle
// ----------------------------------------------------------------------------
// // 1. The Family
// class Vehicle {
//   String name;
//   Vehicle(this.name);
// }
//
// // 2. Ability 1: Driving on land
// mixin Wheeled {
//   void driveOnLand() {
//     print("Rolling over the dirt and rocks.");
//   }
// }
//
// // 3. Ability 2: Moving through water
// mixin Aquatic {
//   void navigateWater() {
//     print("Propellers engaged! Navigating deep water.");
//   }
// }
//
// // TODO 1: Create the AmphibiousTruck class.
// // It must extend Vehicle and use BOTH mixins.
// // Don't forget its constructor!
// class AmphibiousTruck {
// }
//
// void main() {
//   print("=== DEPLOYING TRUCK ===");
//
//   // TODO 2: Create an AmphibiousTruck named "Hydra".
//   // TODO 3: Make the truck drive on land and navigate water!
//
// }

// ----------------------------------------------------------------------------
// Shared Declarations: ✍️ Write & Modify: The Amphibious Vehicle (Starter Helper Declarations)
// ----------------------------------------------------------------------------
// 1. The Family
class Vehicle {
  String name;
  Vehicle(this.name);
}

// 2. Ability 1: Driving on land
mixin Wheeled {
  void driveOnLand() {
    print("Rolling over the dirt and rocks.");
  }
}

// 3. Ability 2: Moving through water
mixin Aquatic {
  void navigateWater() {
    print("Propellers engaged! Navigating deep water.");
  }
}

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer
// ----------------------------------------------------------------------------
// 1. Create the class and add both mixins.
class AmphibiousTruck extends Vehicle with Wheeled, Aquatic {
  AmphibiousTruck(super.name);
}

void example2_checkYourAnswerSolution() {
  print("=== DEPLOYING TRUCK ===");

  // 2. Create the truck.
  AmphibiousTruck hydra = AmphibiousTruck("Hydra");

  // 3. Use both abilities.
  hydra.driveOnLand();
  hydra.navigateWater();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): Test Your Changes
// ----------------------------------------------------------------------------
// mixin Wheeled {

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): Test Your Changes
// ----------------------------------------------------------------------------
// mixin Wheeled on Vehicle {

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Test Your Changes
// ----------------------------------------------------------------------------
// class Skateboard with Wheeled {}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 72: The Copy-and-Combine Superpower: Understanding Mixins');
  print('============================================================');

  print('\n--- Example 1: The Abstract Contract: Asking Classes to Provide Information ---');
  example1_theAbstractContractAsking();

  print('\n--- Exercise Solution: Check Your Answer ---');
  example2_checkYourAnswerSolution();
}
