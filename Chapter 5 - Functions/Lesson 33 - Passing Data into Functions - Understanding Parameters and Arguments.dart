// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 5 — Functions
// Lesson:  Lesson 33: Passing Data into Functions: Understanding Parameters and Arguments
// Run:     dart run "Chapter 5 - Functions/Lesson 33 - Passing Data into Functions - Understanding Parameters and Arguments.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Lesson 33: Passing Data into Functions: Understanding Parameters and Arguments
// ----------------------------------------------------------------------------
// void welcome() {
//   print("Welcome, Kareem!");
// }

// ----------------------------------------------------------------------------
// Shared Declarations: 👀 Recognize: The Dynamic Greeting
// ----------------------------------------------------------------------------
// 1. Create a parameter named "playerName"
void greetPlayer(String playerName) {

  // 2. Use the parameter inside the function
  print("Welcome to the server, $playerName! 🎮");

}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The Dynamic Greeting
// ----------------------------------------------------------------------------
// String playerName

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Dynamic Greeting
// ----------------------------------------------------------------------------
void example1_recognizeTheDynamicGreeting() {
  print("Starting game...");

  // 3. Pass the name Maryam to the function
  greetPlayer("Maryam");

  // 4. Call the same function with a different name
  greetPlayer("Omar");
}

// ----------------------------------------------------------------------------
// Shared Declarations: 🧠 Predict: The Type Mismatch
// ----------------------------------------------------------------------------
// The function definition
void updateHealth(String targetPlayer, int healthAmount) {
  print("$targetPlayer now has $healthAmount HP.");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: ARGUMENT_TYPE_NOT_ASSIGNABLE)): 🧠 Predict: The Type Mismatch
// ----------------------------------------------------------------------------
// void main() {
//   // The arguments are in the wrong order!
//   updateHealth(100, "Maryam");
// }

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Item Shop Calculator
// ----------------------------------------------------------------------------
// 1. Create a function that accepts two parameters
// and returns the total cost as an int.
int calculateTotalCost(int itemPrice, int quantity) {
  int total = itemPrice * quantity;
  return total;
}

void example2_writeModifyTheItem() {
  print("Welcome to the Item Shop!");

  // 2. Calculate the cost of 3 energy drinks
  int energyDrinkCost = calculateTotalCost(50, 3);
  print("Energy Drinks cost: $energyDrinkCost coins.");

  // 3. Reuse the same function for 2 game skins
  int gameSkinCost = calculateTotalCost(120, 2);
  print("Game Skins cost: $gameSkinCost coins.");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): Step 2: Modify the Code
// ----------------------------------------------------------------------------
//     int calculateTotalCost(int itemPrice, int quantity, int discount) {

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
//     int total = (itemPrice * quantity) - discount;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
// int energyDrinkCost = calculateTotalCost(50, 3, 10);
// int gameSkinCost = calculateTotalCost(120, 2, 0);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 33: Passing Data into Functions: Understanding Parameters and Arguments');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Dynamic Greeting ---');
  example1_recognizeTheDynamicGreeting();

  print('\n--- Example 2: ✍️ Write & Modify: The Item Shop Calculator ---');
  example2_writeModifyTheItem();
}
