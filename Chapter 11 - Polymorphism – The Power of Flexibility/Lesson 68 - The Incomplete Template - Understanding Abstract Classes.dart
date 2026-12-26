// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 11 — Polymorphism: The Power of Flexibility
// Lesson:  Lesson 68: The Incomplete Template: Understanding Abstract Classes
// Run:     dart run "Chapter 11 - Polymorphism – The Power of Flexibility/Lesson 68 - The Incomplete Template - Understanding Abstract Classes.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 👀 Recognize: The Abstract Contract
// ----------------------------------------------------------------------------
// abstract class Animal {
//   final String name;
//   const Animal(this.name);
//
//   // 1. ABSTRACT METHOD: Every child class must provide its own version.
//   void makeSound();
//
//   // 2. CONCRETE METHOD: Every child class inherits this method.
//   void sleep() {
//     print("$name curls up and goes to sleep. Zzz...");
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): The Incomplete Blueprint Rule
// ----------------------------------------------------------------------------
// void main() {
//   // Error! You cannot create an object from an abstract class.
//   Animal mysteryAnimal = Animal("Generic");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 🧠 Predict: The Forgotten Contract
// ----------------------------------------------------------------------------
// abstract class Appliance {
//   void turnOn();  // Contract 1
//   void turnOff(); // Contract 2
// }
//
// class Toaster extends Appliance {
//   @override
//   void turnOn() {
//     print("Heating coils glowing red.");
//   }
//   // Oops! We forgot to implement turnOff()!
// }

// ----------------------------------------------------------------------------
// Example 1: Complete Working Example: The Enforced Zoo
// ----------------------------------------------------------------------------
abstract class ZooAnimal {
  final String name;
  const ZooAnimal(this.name);

  // Required methods
  void eat();
  void makeSound();
  void move();

  // Shared method inherited by every animal
  void sleep() {
    print("$name curls up and sleeps peacefully.\n");
  }
}

class Lion extends ZooAnimal {
  const Lion(super.name);

  @override
  void eat() => print("$name tears into fresh meat!");

  @override
  void makeSound() => print("$name roars: ROAAARRR!");

  @override
  void move() => print("$name stalks gracefully through the savanna.");
}

class Penguin extends ZooAnimal {
  const Penguin(super.name);

  @override
  void eat() => print("$name dives into icy water and catches fish!");

  @override
  void makeSound() => print("$name squawks: Squawk! Squawk!");

  @override
  void move() => print("$name waddles awkwardly on the ice.");
}

void example1_completeWorkingExampleThe() {
  // A list that can hold different types of ZooAnimal objects
  List<ZooAnimal> zoo = [
    const Lion("Simba"),
    const Penguin("Skipper"),
  ];

  print("=== MORNING AT THE ZOO ===");
  for (ZooAnimal animal in zoo) {
    animal.move();
    animal.eat();
    animal.makeSound();
    animal.sleep();
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Team Member System
// ----------------------------------------------------------------------------
// // 1. The Abstract Master Blueprint
// abstract class TeamMember {
//   final String name;
//   int workload = 100;
//
//   TeamMember(this.name);
//
//   // TODO 1: Declare an abstract performTask() method.
//
//   // A concrete method inherited by every team member
//   void completeWork(int amount) {
//     workload -= amount;
//     print("$name completed $amount work units! Remaining workload: $workload.");
//   }
// }
//
// // 2. The Concrete Child Class
// class Developer extends TeamMember {
//   Developer(super.name);
//
//   // TODO 2: Override performTask() and print a message
//   // describing the developer's work.
// }
//
// void main() {
//   print("=== TEAM WORK SESSION ===");
//
//   // TODO 3: Create a Developer named "Alex".
//   // Call performTask(), then let Alex complete 25 work units.
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// void performTask();

// ----------------------------------------------------------------------------
// Reference Snippet (Code fragment / illustrative snippet): Check Your Answer
// ----------------------------------------------------------------------------
// @override
// void performTask() {
//   print("$name is writing and testing code.");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// Developer developer = Developer("Alex");
// developer.performTask();
// developer.completeWork(25);

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer
// ----------------------------------------------------------------------------
abstract class TeamMember {
  final String name;
  int workload = 100;

  TeamMember(this.name);

  void performTask();

  void completeWork(int amount) {
    workload -= amount;
    print("$name completed $amount work units! Remaining workload: $workload.");
  }
}

class Developer extends TeamMember {
  Developer(super.name);

  @override
  void performTask() {
    print("$name is writing and testing code.");
  }
}

void example2_checkYourAnswerSolution() {
  print("=== TEAM WORK SESSION ===");

  Developer developer = Developer("Alex");
  developer.performTask();
  developer.completeWork(25);
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 68: The Incomplete Template: Understanding Abstract Classes');
  print('============================================================');

  print('\n--- Example 1: Complete Working Example: The Enforced Zoo ---');
  example1_completeWorkingExampleThe();

  print('\n--- Exercise Solution: Check Your Answer ---');
  example2_checkYourAnswerSolution();
}
