// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 10 — Inheritance: Sharing and Extending Code
// Lesson:  Lesson 64: The Class Family Tree: Understanding Inheritance
// Run:     dart run "Chapter 10 - Inheritance – Sharing and Extending Code/Lesson 64 - The Class Family Tree - Understanding Inheritance.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The `extends` Keyword
// ----------------------------------------------------------------------------
// 1. The Parent Class (The Master Blueprint)
class Animal {
  String name = "Unknown Animal";

  void eat() {
    print("$name is eating food.");
  }
}

// 2. The Child Class
// Dog inherits the properties and methods from Animal.
class Dog extends Animal {
  // The Dog has its own unique behavior!
  void bark() {
    print("Woof! Woof!");
  }
}

void example1_recognizeTheExtendsKeyword() {
  // Create a Dog object
  Dog buddy = Dog();

  // Use the Parent's property
  buddy.name = "Buddy";

  // Use the Parent's method
  buddy.eat(); // Output: Buddy is eating food.

  // Use the Child's own method
  buddy.bark(); // Output: Woof! Woof!
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Family Tree (Multilevel Inheritance)
// ----------------------------------------------------------------------------
class Vehicle {
  void startEngine() => print("Vroom!");
}

// Level 2: Car inherits from Vehicle
class Car extends Vehicle {
  void honkHorn() => print("Beep beep!");
}

// Level 3: RaceCar inherits from Car
class RaceCar extends Car {
  void deployParachute() => print("Parachute deployed!");
}

void example2_predictTheFamilyTree() {
  RaceCar lightning = RaceCar();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): An Important Dart Rule
// ----------------------------------------------------------------------------
// // Invalid Dart code!
// class FlyingCar extends Car, Airplane {}

// ----------------------------------------------------------------------------
// Example 3: Overriding Methods (Customizing the Parent)
// ----------------------------------------------------------------------------
class AnimalEx3 {
  void makeSound() {
    print("Generic animal noise");
  }
}

class DogEx3 extends AnimalEx3 {
  // Provide a specialized version of the Parent's method
  @override
  void makeSound() {
    print("Woof! Woof!");
  }
}

void example3_overridingMethodsCustomizingThe() {
  DogEx3 fido = DogEx3();
  fido.makeSound(); // Output: Woof! Woof!
}

// ----------------------------------------------------------------------------
// Example 4: The `super` Keyword (Using the Parent's Behavior)
// ----------------------------------------------------------------------------
class AnimalEx4 {
  void sleep() {
    print("Zzzzz... The animal is asleep.");
  }
}

class DogEx4 extends AnimalEx4 {
  @override
  void sleep() {
    // 1. Call the Parent's method first
    super.sleep();

    // 2. Add the Dog's own behavior
    print("The dog is dreaming about chasing cars.");
  }
}

void example4_theSuperKeywordUsing() {
  DogEx4 myDog = DogEx4();
  myDog.sleep();

  // Output:
  // Zzzzz... The animal is asleep.
  // The dog is dreaming about chasing cars.
}

// ----------------------------------------------------------------------------
// Example 5: Constructors and Inheritance (Building Specialized Products)
// ----------------------------------------------------------------------------
class Product {
  String name;
  double price;

  // The Parent constructor requires a name and price
  Product(this.name, this.price);
}

class Laptop extends Product {
  int ram;

  // Pass the name and price to the Parent constructor
  Laptop(super.name, super.price, this.ram);
}

void example5_constructorsAndInheritanceBuilding() {
  // Provide the product details and RAM
  Laptop myLaptop = Laptop("ProBook", 45000.0, 16);

  print("${myLaptop.name} costs \$${myLaptop.price} and has ${myLaptop.ram} GB of RAM.");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Constructors and Inheritance (Building Specialized Products)
// ----------------------------------------------------------------------------
// ProBook costs $45000.0 and has 16 GB of RAM.

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Constructors and Inheritance (Building Specialized Products)
// ----------------------------------------------------------------------------
// Laptop(super.name, super.price, this.ram);

// ----------------------------------------------------------------------------
// Example 6: ✍️ Write &amp; Modify: The Employee Database
// ----------------------------------------------------------------------------
// 1. The Parent Class (The Master Blueprint)
class Employee {
  String name;
  double baseSalary;

  Employee(this.name, this.baseSalary);
  void displayInfo() {
    print("Employee: $name | Salary: \$$baseSalary");
  }
  double calculatePay() {
    return baseSalary;
  }
}

// 2. The Child Class (The Specialized Manager)
class Manager extends Employee {
  int teamSize;

  // Pass the name and salary to the Parent constructor
  Manager(super.name, super.baseSalary, this.teamSize);

  // 3. Override the Parent's displayInfo() method
  @override
  void displayInfo() {
    // Display the information provided by the Parent
    super.displayInfo();

    // Add the Manager's extra information
    print("Team Size: $teamSize members");
  }

  // 4. Override the Parent's calculatePay() method
  @override
  double calculatePay() {
    // Managers receive $1000 for every team member
    double bonus = teamSize * 1000.0;
    return baseSalary + bonus;
  }
}

void example6_writeAmpModifyThe() {
  print("=== Tech Corp Payroll ===");

  // Create a regular Employee
  Employee standardWorker = Employee("Alice", 50000.0);

  standardWorker.displayInfo();
  print("Total Pay: \$${standardWorker.calculatePay()}\n");

  // Create a Manager
  Manager theBoss = Manager("Bob", 80000.0, 5);
  theBoss.displayInfo();
  print("Total Pay: \$${theBoss.calculatePay()}");
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 64: The Class Family Tree: Understanding Inheritance');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The `extends` Keyword ---');
  example1_recognizeTheExtendsKeyword();

  print('\n--- Example 2: 🧠 Predict: The Family Tree (Multilevel Inheritance) ---');
  example2_predictTheFamilyTree();

  print('\n--- Example 3: Overriding Methods (Customizing the Parent) ---');
  example3_overridingMethodsCustomizingThe();

  print('\n--- Example 4: The `super` Keyword (Using the Parent\'s Behavior) ---');
  example4_theSuperKeywordUsing();

  print('\n--- Example 5: Constructors and Inheritance (Building Specialized Products) ---');
  example5_constructorsAndInheritanceBuilding();

  print('\n--- Example 6: ✍️ Write &amp; Modify: The Employee Database ---');
  example6_writeAmpModifyThe();
}
