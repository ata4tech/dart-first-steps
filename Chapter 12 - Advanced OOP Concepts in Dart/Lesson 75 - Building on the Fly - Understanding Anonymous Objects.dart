// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 12 — Advanced OOP Concepts in Dart
// Lesson:  Lesson 75: Building on the Fly: Understanding Anonymous Objects
// Run:     dart run "Chapter 12 - Advanced OOP Concepts in Dart/Lesson 75 - Building on the Fly - Understanding Anonymous Objects.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lesson 75: Building on the Fly: Understanding Anonymous Objects
// ----------------------------------------------------------------------------
// Animal myDog = Animal('Rex', 25.0);

// ----------------------------------------------------------------------------
// Example 1: The Trap: The Cluttered Workspace
// ----------------------------------------------------------------------------
class Car {
  final String brand;
  final int year;
  const Car(this.brand, this.year);
}

void example1_theTrapTheCluttered() {
  // Create three separate variables
  Car car1 = Car('Toyota', 2015);
  Car car2 = Car('Ford', 2018);
  Car car3 = Car('Tesla', 2022);

  // Add the objects to the list
  List<Car> inventory = [car1, car2, car3];
}

// ----------------------------------------------------------------------------
// Example 2: 👀 Recognize: Building on the Fly
// ----------------------------------------------------------------------------
void example2_recognizeBuildingOnThe() {
  // Create the objects directly inside the list
  List<Car> inventory = [
    Car('Toyota', 2015),
    Car('Ford', 2018),
    Car('Tesla', 2022),
  ];

  for (Car vehicle in inventory) {
    print('${vehicle.brand} built in ${vehicle.year}');
  }
}

// ----------------------------------------------------------------------------
// Example 3: The `const` Optimization
// ----------------------------------------------------------------------------
void example3_theConstOptimization() {
  // The list and its objects are all constant
  const List<Car> inventory = [
    Car('Toyota', 2015),
    Car('Ford', 2018),
    Car('Tesla', 2022),
  ];
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 🧠 Predict: The "Return Instantly" Pattern
// ----------------------------------------------------------------------------
// class Product {
//   final String name;
//   final double price;
//   const Product(this.name, this.price);
// }
//
// // Function 1: Using a temporary variable
// Product getSmallProduct() {
//   Product product = Product('Notebook', 25.0);
//   return product;
// }
//
// // Function 2: Returning the object directly
// Product getLargeProduct() {
//   return Product('Office Chair', 1200.0);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The "Return Instantly" Pattern
// ----------------------------------------------------------------------------
// return Product('Office Chair', 1200.0);

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Zoo Nutrition Calculator
// ----------------------------------------------------------------------------
// class Animal {
//   final String name;
//   final double weight;
//   const Animal(this.name, this.weight);
// }
//
// void main() {
//   // TODO 1: Create a const List of Animals!
//   // Add three anonymous objects directly inside the list:
//   // - Jack, 50.0
//   // - Kitty, 5.0
//   // - Baloo, 300.0
//   const List<Animal> zooAnimals = [
//   ];
//
//   print('=== DAILY FEEDING REPORT ===');
//
//   // TODO 2: Write a for-in loop to go through zooAnimals.
//   // Calculate the daily food amount: weight * 0.05
//   // Print: '[Name] needs [foodAmount] kg of food.'
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// // 1. Create the list using anonymous objects
// const List<Animal> zooAnimals = [
//   Animal('Jack', 50.0),
//   Animal('Kitty', 5.0),
//   Animal('Baloo', 300.0),
// ];
//
// // 2. Calculate the daily food amount for each animal
// for (Animal creature in zooAnimals) {
//   double dailyFood = creature.weight * 0.05;
//
//   print(
//     '${creature.name} needs ${dailyFood.toStringAsFixed(1)} kg of food.',
//   );
// }

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 75: Building on the Fly: Understanding Anonymous Objects');
  print('============================================================');

  print('\n--- Example 1: The Trap: The Cluttered Workspace ---');
  example1_theTrapTheCluttered();

  print('\n--- Example 2: 👀 Recognize: Building on the Fly ---');
  example2_recognizeBuildingOnThe();

  print('\n--- Example 3: The `const` Optimization ---');
  example3_theConstOptimization();
}
