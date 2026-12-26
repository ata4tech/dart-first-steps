// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 3 — Control Flow: Making Decisions
// Lesson:  Lesson 23: The Vault's Inner Doors: Understanding Nested Conditional Statements
// Run:     dart run "Chapter 3 - Control Flow - Making Decisions/Lesson 23 - The Vault's Inner Doors - Understanding Nested Conditional Statements.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Step-by-Step Decisions Matter
// ----------------------------------------------------------------------------
// if (fingerprintIsCorrect && passwordIsCorrect) {
//   print("Vault unlocked!");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Structure: Boxes Inside Boxes
// ----------------------------------------------------------------------------
// if (firstCondition) {
//   // The first condition is true!
//   if (secondCondition) {
//     // The second condition is also true!
//   }
// }

// ----------------------------------------------------------------------------
// Example 1: The Jungle Research Station
// ----------------------------------------------------------------------------
void example1_theJungleResearchStation() {
  bool hasMap = true;
  int flashlightBatteries = 0;

  // Outer Check: Does the explorer have a map?
  if (hasMap) {
    // Inner Check: Does the flashlight have batteries?
    if (flashlightBatteries > 0) {
      print("You navigate the dark cave and reach the research station! 🧭");
    } else {
      print("It is too dark to read the map! You need batteries. 🔋");
    }
  } else {
    print("You are lost in the jungle. Go find a map first! 🗺️");
  }
}

// ----------------------------------------------------------------------------
// Example 2: The Arcade Champion
// ----------------------------------------------------------------------------
void example2_theArcadeChampion() {
  int racePosition = 1;
  int coinsCollected = 50;
  bool beatTimeLimit = false;

  if (racePosition == 1) {
    print("Gold medal secured! 🥇");

    if (coinsCollected >= 30) {
      print("Coin bonus unlocked! 💰");
      if (beatTimeLimit) {
        print("ULTIMATE CHAMPION! You beat the clock! 🏆");
      } else {
        print("So close! You were just a few seconds too slow.");
      }
    } else {
      print("You won the race, but didn't collect enough coins.");
    }
  } else {
    print("You must finish in 1st place to win the tournament.");
  }
}

// ----------------------------------------------------------------------------
// Example 3: Space Pizza Delivery
// ----------------------------------------------------------------------------
void example3_spacePizzaDelivery() {
  bool isLoggedIn = true;
  int pizzasInCart = 2;
  bool hasSpaceCredits = true;

  if (isLoggedIn) {
    print("User recognized. Welcome back to Space Pizza!");
    if (pizzasInCart > 0) {
      print("You have $pizzasInCart pizzas ready to order.");

      if (hasSpaceCredits) {
        print("Payment accepted. Blast off! Your pizza is on the way! 🚀🍕");
      } else {
        print("Error: You need more space-credits to buy this.");
      }
    } else {
      print("Your cart is empty. Add some pizza first!");
    }
  } else {
    print("Please log in to order food.");
  }
}

// ----------------------------------------------------------------------------
// Example 4: Advanced Moves: Protecting Your Calculations
// ----------------------------------------------------------------------------
void example4_advancedMovesProtectingYour() {
  double totalScore = 180.0;
  int numberOfTests = 0;
  bool isGradingDay = true;

  if (isGradingDay) {
    print("It's time to calculate grades!");

    // Check that the student took at least one test
    if (numberOfTests > 0) {
      double finalGrade = totalScore / numberOfTests;
      print("The final grade is: $finalGrade");
    } else {
      print("Cannot calculate a grade because the student took zero tests.");
    }
  } else {
    print("Relax, it is not grading day yet.");
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 23: The Vault\'s Inner Doors: Understanding Nested Conditional Statements');
  print('============================================================');

  print('\n--- Example 1: The Jungle Research Station ---');
  example1_theJungleResearchStation();

  print('\n--- Example 2: The Arcade Champion ---');
  example2_theArcadeChampion();

  print('\n--- Example 3: Space Pizza Delivery ---');
  example3_spacePizzaDelivery();

  print('\n--- Example 4: Advanced Moves: Protecting Your Calculations ---');
  example4_advancedMovesProtectingYour();
}
