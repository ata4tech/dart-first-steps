// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 5 — Functions
// Lesson:  Lesson 34: Default Settings: Working with Optional Parameters
// Run:     dart run "Chapter 5 - Functions/Lesson 34 - Default Settings - Working with Optional Parameters.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Space Pizza Robot
// ----------------------------------------------------------------------------
// 'size' is required.
// 'topping' is optional and defaults to "Cheese".
void orderPizza(String size, [String topping = "Cheese"]) {
  print("Baking a $size pizza with $topping! 🍕");
}

void example1_recognizeTheSpacePizza() {
  print("--- Order 1 ---");

  // We provide only the required argument.
  // Dart uses "Cheese" automatically.
  orderPizza("Large");
  print("--- Order 2 ---");

  // We provide our own topping instead of the default.
  orderPizza("Small", "Pepperoni");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Rule 1: Required Parameters Come First
// ----------------------------------------------------------------------------
// void buildHouse(String walls, [String roof = "Wood"]) {}

// ----------------------------------------------------------------------------
// Reference Snippet (Incorrect syntax demonstration): Rule 1: Required Parameters Come First
// ----------------------------------------------------------------------------
// void buildHouse([String roof = "Wood"], String walls) {}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Rule 2: Optional Parameters Can Have Default Values
// ----------------------------------------------------------------------------
// void greet(String name, [String greeting = "Hello"]) {
//   print("$greeting, $name!");
// }

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Pet Adoption Center
// ----------------------------------------------------------------------------
void adoptPet(String species, [String name = "Buddy", int age = 1]) {
  print("Congratulations! You adopted a $species.");
  print("Its name is $name, and it is $age year(s) old! 🐾");
}

void example2_predictThePetAdoption() {
  print("--- Customer 1 ---");
  adoptPet("Dog");

  print("--- Customer 2 ---");
  adoptPet("Cat", "Luna");

  print("--- Customer 3 ---");
  adoptPet("Parrot", "Captain", 5);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Limitation: You Cannot Skip an Optional Parameter
// ----------------------------------------------------------------------------
// void adoptPet(String species, [String name = "Buddy", int age = 1]) {
//   print("Congratulations! You adopted a $species.");
//   print("Its name is $name, and it is $age year(s) old!");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Limitation: You Cannot Skip an Optional Parameter
// ----------------------------------------------------------------------------
// // This is invalid Dart syntax!
// adoptPet("Hamster", , 3);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Limitation: You Cannot Skip an Optional Parameter
// ----------------------------------------------------------------------------
// adoptPet("Hamster", 3);

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: The Space Explorer Loadout
// ----------------------------------------------------------------------------
// One required parameter and two optional parameters.
void equipAstronaut(String name, [int oxygenTanks = 2, String tool = "Laser"]) {
  print("====================================");
  print("🧑‍🚀 Astronaut: $name");
  print("💨 Oxygen Tanks: $oxygenTanks");
  print("🛠️ Tool: $tool");
  print("Status: Ready for launch!");
  print("====================================\n");
}

void example3_writeModifyTheSpace() {
  print("Equipping the crew...\n");

  // Astronaut 1: Uses all the default settings.
  equipAstronaut("Commander Alex");

  // Astronaut 2: Changes the oxygen tanks only.
  equipAstronaut("Pilot Maryam", 4);

  // Astronaut 3: Changes both optional values.
  equipAstronaut("Engineer Rex", 1, "Wrench");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
//     print("🚀 Jetpack Equipped: $hasJetpack");

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 34: Default Settings: Working with Optional Parameters');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Space Pizza Robot ---');
  example1_recognizeTheSpacePizza();

  print('\n--- Example 2: 🧠 Predict: The Pet Adoption Center ---');
  example2_predictThePetAdoption();

  print('\n--- Example 3: ✍️ Write & Modify: The Space Explorer Loadout ---');
  example3_writeModifyTheSpace();
}
