// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 8 — OOP Fundamentals
// Lesson:  Lesson 53: Building Digital Blueprints: An Introduction to Object-Oriented Programming
// Run:     dart run "Chapter 8 - OOP Fundamentals/Lesson 53 - Building Digital Blueprints - An Introduction to Object-Oriented Programming.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: The Problem: Scattered Sticky Notes
// ----------------------------------------------------------------------------
// Player 1 Data
String player1Name = 'Alice';

int player1Health = 100;

// Player 2 Data
String player2Name = 'Bob';

int player2Health = 80;

// A separate function
void printPlayerProfile(String name, int health) {
  print('Profile: $name has $health HP');
}

void example1_theProblemScatteredSticky() {
  // We accidentally mix up the players' information!
  printPlayerProfile(player2Name, player1Health);

  // Output: Profile: Bob has 100 HP
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Problem: Scattered Sticky Notes
// ----------------------------------------------------------------------------
// printPlayerProfile(player2Name, player1Health);

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Step 1: Create the Blueprint (The Class)
// ----------------------------------------------------------------------------
// class Human {
//   // We will define what makes a human here!
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Step 2: Add Properties (The Information)
// ----------------------------------------------------------------------------
// class Human {
//   String? name;
//   double? height;
// }

// ----------------------------------------------------------------------------
// Example 2: Step 3: Create an Object (Instantiation)
// ----------------------------------------------------------------------------
class Human {
  String? name;
  double? height;
}

void example2_step3CreateAn() {
  // 1. Create a Human object named maryam
  Human maryam = Human();

  // 2. Give Maryam her information
  maryam.name = 'Maryam';
  maryam.height = 1.65;

  // 3. Display the information
  print('Name: ${maryam.name}');
  print('Height: ${maryam.height}m');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 3: Create an Object (Instantiation)
// ----------------------------------------------------------------------------
// Human maryam = Human();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 4: Access Properties Using the Dot Operator (`.`)
// ----------------------------------------------------------------------------
// maryam.name = 'Maryam';
// maryam.height = 1.65;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 4: Access Properties Using the Dot Operator (`.`)
// ----------------------------------------------------------------------------
// text.length
// text.toUpperCase()

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: Independent Objects
// ----------------------------------------------------------------------------
class Car {
  String? color;
}

void example3_predictIndependentObjects() {
  Car car1 = Car();
  car1.color = 'Red';

  Car car2 = Car();
  car2.color = 'Blue';

  // Change the color of car1
  car1.color = 'Green';

  print('Car 2 is ${car2.color}');
}

// ----------------------------------------------------------------------------
// Example 4: Adding Your First Method (An Action!)
// ----------------------------------------------------------------------------
class HumanEx4 {
  String? name;

  // A method that belongs to the class
  void sayHello() {
    print('Hello! My name is $name.');
  }
}

void example4_addingYourFirstMethod() {
  HumanEx4 youssef = HumanEx4();
  youssef.name = 'Youssef';

  youssef.sayHello();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Adding Your First Method (An Action!)
// ----------------------------------------------------------------------------
// youssef.sayHello();

// ----------------------------------------------------------------------------
// Example 5: ✍️ Write & Modify: The Temperature Converter
// ----------------------------------------------------------------------------
class Temperature {
  // Property: Stores the temperature in Celsius
  double? celsius;

  // Method 1: Convert Celsius to Fahrenheit
  double toFahrenheit() {
    return (celsius! * 9 / 5) + 32;
  }

  // Method 2: Convert Celsius to Kelvin
  double toKelvin() {
    return celsius! + 273.15;
  }
}

void example5_writeModifyTheTemperature() {
  // 1. Create a Temperature object
  Temperature temp = Temperature();

  // 2. Set its Celsius value
  temp.celsius = 25.0;

  // 3. Call the conversion methods
  print('Fahrenheit: ${temp.toFahrenheit()}');
  print('Kelvin: ${temp.toKelvin()}');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 53: Building Digital Blueprints: An Introduction to Object-Oriented Programming');
  print('============================================================');

  print('\n--- Example 1: The Problem: Scattered Sticky Notes ---');
  example1_theProblemScatteredSticky();

  print('\n--- Example 2: Step 3: Create an Object (Instantiation) ---');
  example2_step3CreateAn();

  print('\n--- Example 3: 🧠 Predict: Independent Objects ---');
  example3_predictIndependentObjects();

  print('\n--- Example 4: Adding Your First Method (An Action!) ---');
  example4_addingYourFirstMethod();

  print('\n--- Example 5: ✍️ Write & Modify: The Temperature Converter ---');
  example5_writeModifyTheTemperature();
}
