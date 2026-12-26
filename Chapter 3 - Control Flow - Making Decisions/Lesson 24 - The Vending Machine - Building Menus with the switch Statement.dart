// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 3 — Control Flow: Making Decisions
// Lesson:  Lesson 24: The Vending Machine: Building Menus with the `switch` Statement
// Run:     dart run "Chapter 3 - Control Flow - Making Decisions/Lesson 24 - The Vending Machine - Building Menus with the switch Statement.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Abbreviated code snippet): What Is a `switch` Statement?
// ----------------------------------------------------------------------------
// if (selectedFlavor == 'Vanilla') {
//   print('Scooping Vanilla!');
// } else if (selectedFlavor == 'Chocolate') {
//   print('Scooping Chocolate!');
// } else if (selectedFlavor == 'Strawberry') {
//   print('Scooping Strawberry!');
// }
// // ... and 17 more else if blocks!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Blueprint: Building the Machine
// ----------------------------------------------------------------------------
// switch (variableToLookAt) {
//   case exactValue1:
//     // Runs if the variable matches exactValue1
//   case exactValue2:
//     // Runs if the variable matches exactValue2
//   default:
//     // Runs if no case matches
// }

// ----------------------------------------------------------------------------
// Example 1: The Ice Cream Ordering Screen
// ----------------------------------------------------------------------------
void example1_theIceCreamOrdering() {
  String selectedFlavor = 'Chocolate';

  // Check the selected flavor
  switch (selectedFlavor) {
    case 'Vanilla':
      print('Your Vanilla ice cream is being prepared! 🍦');
    case 'Chocolate':
      print('Your Chocolate ice cream is being prepared! 🍫');
    case 'Strawberry':
      print('Your Strawberry ice cream is being prepared! 🍓');
    default:
      print('Sorry, that flavor is not available. ❌');
  }
}

// ----------------------------------------------------------------------------
// Example 2: The Robot Pet: A Case-Sensitive Trap!
// ----------------------------------------------------------------------------
void example2_theRobotPetA() {
  String voiceCommand = 'Dance';

  switch (voiceCommand) {
    case 'sit':
      print('The robot dog sits down. 🐕');
    case 'bark':
      print('The robot dog says: WOOF! 🔊');
    case 'dance':
      print('The robot dog does a backflip! 🎶');
    default:
      print('The robot dog tilts its head in confusion. ❓');
  }
}

// ----------------------------------------------------------------------------
// Example 3: Grouping Menu Items
// ----------------------------------------------------------------------------
void example3_groupingMenuItems() {
  String shirtSize = 'Medium';

  switch (shirtSize) {
    // Small OR Medium
    case 'Small' || 'Medium':
      print('Standard size selected. Cost is 20 Space Credits. 🪙');
    // Large OR Extra Large
    case 'Large' || 'Extra Large':
      print('Large size selected. Cost is 25 Space Credits. 🪙');
    default:
      print('Custom size required. Please visit the tailor bot. 🤖');
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 24: The Vending Machine: Building Menus with the `switch` Statement');
  print('============================================================');

  print('\n--- Example 1: The Ice Cream Ordering Screen ---');
  example1_theIceCreamOrdering();

  print('\n--- Example 2: The Robot Pet: A Case-Sensitive Trap! ---');
  example2_theRobotPetA();

  print('\n--- Example 3: Grouping Menu Items ---');
  example3_groupingMenuItems();
}
