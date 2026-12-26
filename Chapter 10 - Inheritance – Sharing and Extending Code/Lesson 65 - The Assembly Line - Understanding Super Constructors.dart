// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 10 — Inheritance: Sharing and Extending Code
// Lesson:  Lesson 65: The Assembly Line: Understanding Super Constructors
// Run:     dart run "Chapter 10 - Inheritance – Sharing and Extending Code/Lesson 65 - The Assembly Line - Understanding Super Constructors.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Problem: The Parent Is Missing Information
// ----------------------------------------------------------------------------
// class Animal {
//   String name;
//
//   // Every Animal must receive a name.
//   Animal(this.name);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): The Problem: The Parent Is Missing Information
// ----------------------------------------------------------------------------
// class Dog extends Animal {
//   String breed;
//
//   // Error! The parent constructor still needs a name.
//   Dog(this.breed);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Traditional Way (Before Dart 2.17)
// ----------------------------------------------------------------------------
// class Dog extends Animal {
//   String breed;
//
//   // Receive the name and breed.
//   // Store the breed in the Dog class.
//   // Pass the name to the Animal constructor.
//   Dog(String name, this.breed) : super(name);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Traditional Way (Before Dart 2.17)
// ----------------------------------------------------------------------------
// : super(name)

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Modern Way (`super.`)
// ----------------------------------------------------------------------------
class Animal {
  String name;
  Animal(this.name);
}

class Dog extends Animal {
  String breed;

  // Pass the name directly to the parent constructor.
  Dog(super.name, this.breed);
}

void example1_recognizeTheModernWay() {
  Dog buddy = Dog('Buddy', 'Golden Retriever');
  print('${buddy.name} is a ${buddy.breed}.');
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Named Parameter Pipeline
// ----------------------------------------------------------------------------
class User {
  String id;
  String email;

  User({
    required this.id,
    required this.email,
  });
}

class Admin extends User {
  String adminLevel;

  Admin({
    required super.id,
    required super.email,
    required this.adminLevel,
  });
}

void example2_predictTheNamedParameter() {
  Admin boss = Admin(
    email: 'boss@company.com',
    adminLevel: 'Top Secret',
    id: '999',
  );
}

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: The Zoo Hierarchy
// ----------------------------------------------------------------------------
// Level 1: The Foundation
class AnimalEx3 {
  final String species;
  final String name;

  AnimalEx3({
    required this.species,
    required this.name,
  });
}

// Level 2: The Middle Floor
class Mammal extends AnimalEx3 {
  final String furColor;

  Mammal({
    required super.species,
    required super.name,
    required this.furColor,
  });
}

// Level 3: The Penthouse
class Lion extends Mammal {
  final String prideRole;

  Lion({
    required super.name,
    required super.furColor,
    required this.prideRole,
  }) : super(species: 'Lion');
}

void example3_writeModifyTheZoo() {
  Lion mufasa = Lion(
    name: 'Mufasa',
    furColor: 'Golden',
    prideRole: 'King',
  );

  print('${mufasa.name} the ${mufasa.species} has ${mufasa.furColor} fur.');
  print('Role: ${mufasa.prideRole}');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): Step 1: Run the Code
// ----------------------------------------------------------------------------
// }) : super(species: 'Lion');

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 65: The Assembly Line: Understanding Super Constructors');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Modern Way (`super.`) ---');
  example1_recognizeTheModernWay();

  print('\n--- Example 2: 🧠 Predict: The Named Parameter Pipeline ---');
  example2_predictTheNamedParameter();

  print('\n--- Example 3: ✍️ Write & Modify: The Zoo Hierarchy ---');
  example3_writeModifyTheZoo();
}
