// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 5 — Functions
// Lesson:  Lesson 31: The Super Shortcut: Understanding the Fundamentals of Functions
// Run:     dart run "Chapter 5 - Functions/Lesson 31 - The Super Shortcut - Understanding the Fundamentals of Functions.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Abbreviated code snippet): The Trap: The Copy-Paste Nightmare
// ----------------------------------------------------------------------------
// // Level 1 Launch
// print("🚀 Initiating launch sequence...");
// print("🔥 Engines engaged!");
// print("✨ We have liftoff!");
//
// // Level 2 Launch
// print("🚀 Initiating launch sequence...");
// print("🔥 Engines engaged!");
// print("✨ We have liftoff!");
// // ... and repeat this for all 50 levels!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Trap: The Copy-Paste Nightmare
// ----------------------------------------------------------------------------
// print("💥 Hyper-drive engaged!");

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Blueprint: Building the Shortcut
// ----------------------------------------------------------------------------
// void launchShip() {
//   print("🚀 Initiating launch sequence...");
//   print("💥 Hyper-drive engaged!");
//   print("✨ We have liftoff!");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Pressing the Button: Calling a Function
// ----------------------------------------------------------------------------
// launchShip();

// ----------------------------------------------------------------------------
// Example 1: Pressing the Button: Calling a Function
// ----------------------------------------------------------------------------
// 1. Define the function
void launchShip() {
  print("🚀 Initiating launch sequence...");
  print("💥 Hyper-drive engaged!");
  print("✨ We have liftoff!");
}

void example1_pressingTheButtonCalling() {
  print("Welcome to Space Explorer Game!");

  // 3. Call the function
  launchShip();
  print("Ship is now in orbit.");
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Function Journey
// ----------------------------------------------------------------------------
void makeSandwich() {
  print("2. Putting peanut butter on bread.");
  print("3. Putting jelly on bread.");
}

void example2_predictTheFunctionJourney() {
  print("1. I am hungry!");
  makeSandwich();
  print("4. Time to eat!");
}

// ----------------------------------------------------------------------------
// Example 3: Leveling Up: Functions + Loops
// ----------------------------------------------------------------------------
// A reusable function
void rechargeShields() {
  print("Shields low! Recharging...");

  // A loop inside the function
  for (int i = 1; i <= 3; i++) {
    print("Charging level $i ⚡");
  }
  print("Shields fully restored! 🛡️\n");
}

void example3_levelingUpFunctionsLoops() {
  print("--- BATTLE 1 ---");
  print("Enemy alien attacks!");
  rechargeShields();

  print("--- BATTLE 2 ---");
  print("Asteroid hits the ship!");
  rechargeShields();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: EXPECTED_TOKEN)): Step 1: Write the Blueprint
// ----------------------------------------------------------------------------
// // Function 1: Prints a dividing line
// void printDivider() {
//   print("===============================");
// }
//
// // Function 2: Displays the agent's information
// void showAgentProfile() {
//   String agentName = "Agent X";
//   int missionsCompleted = 42;
//
//   printDivider();
//   print("TOP SECRET: SPY PROFILE")
//   printDivider();
//   print("Name: $agentName");
//   print("Successful Missions: $missionsCompleted");
//   print("Status: Active and Dangerous");
//   printDivider();
// }
//
// void main() {
//   print("Booting up security terminal...\n");
//
//   // Display the agent's profile
//   showAgentProfile();
// }

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 31: The Super Shortcut: Understanding the Fundamentals of Functions');
  print('============================================================');

  print('\n--- Example 1: Pressing the Button: Calling a Function ---');
  example1_pressingTheButtonCalling();

  print('\n--- Example 2: 🧠 Predict: The Function Journey ---');
  example2_predictTheFunctionJourney();

  print('\n--- Example 3: Leveling Up: Functions + Loops ---');
  example3_levelingUpFunctionsLoops();
}
