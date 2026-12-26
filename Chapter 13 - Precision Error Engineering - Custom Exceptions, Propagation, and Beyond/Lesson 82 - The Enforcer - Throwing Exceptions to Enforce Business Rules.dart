// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 13 — Precision Error Engineering: Custom Exceptions, Propagation, and Beyond
// Lesson:  Lesson 82: The Enforcer: Throwing Exceptions to Enforce Business Rules
// Run:     dart run "Chapter 13 - Precision Error Engineering - Custom Exceptions, Propagation, and Beyond/Lesson 82 - The Enforcer - Throwing Exceptions to Enforce Business Rules.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: Recognize: The Rollercoaster Bouncer
// ----------------------------------------------------------------------------
void rideRollercoaster(int heightInInches) {
  // 1. THE GUARD CLAUSE
  // Check whether the visitor is too short.
  if (heightInInches < 48) {
    throw ArgumentError(
      'You must be at least 48 inches tall to ride!',
    );
  }
  
  // 2. THE MAIN LOGIC
  // This only runs if the visitor passes the check.
  print('Buckle up! The ride is starting!');
}

void example1_theRollercoasterBouncer() {
  // This visitor is too short.
  rideRollercoaster(40);
}

// ----------------------------------------------------------------------------
// Example 2: Choosing the Right Exception
// ----------------------------------------------------------------------------
class Spaceship {
  bool isEngineOn = false;

  void hyperjump(int distance) {
    // Guard Clause 1: Check the engine.
    if (!isEngineOn) {
      throw StateError('Cannot jump! The engine is offline.');
    }
    // Guard Clause 2: Check the distance.
    if (distance <= 0) {
      throw ArgumentError('Distance must be greater than zero!');
    }
    print('Jumping $distance lightyears!');
  }
}

void example2_choosingTheRightException() {
  Spaceship falcon = Spaceship();
  falcon.hyperjump(100);
}

// ----------------------------------------------------------------------------
// Example 3: Catching Exceptions in `main()`
// ----------------------------------------------------------------------------
void example3_catchingExceptionsInMain() {
  Spaceship falcon = Spaceship();
  print('--- Initiating Jump Sequence ---');

  try {
    falcon.hyperjump(100);
  } on StateError catch (e) {
    print('🔧 Mechanics Alert: ${e.message}');
  } on ArgumentError catch (e) {
    print('🗺️ Navigation Alert: ${e.message}');
  }
  print('--- Sequence Complete ---');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): Challenge 1: The Password Guard
// ----------------------------------------------------------------------------
// void validatePassword(String password) {
//   // TODO 1: Add a Guard Clause!
//   // If the password has fewer than 8 characters,
//   // throw an ArgumentError.
//   // Message: "Password must be at least 8 characters long."
//
//   // TODO 2: Add another Guard Clause!
//   // If the password is exactly "12345678",
//   // throw an ArgumentError.
//   // Message: "Password is too common."
//   print('✅ Password accepted!');
// }
// void main() {
//   try {
//     // TODO 3: Call validatePassword() with "pass".
//
//   } on ArgumentError catch (e) {
//     print('❌ Validation Failed: ${e.message}');
//   }
// }

// ----------------------------------------------------------------------------
// Example 4: Challenge 1: The Password Guard
// ----------------------------------------------------------------------------
void validatePassword(String password) {
  if (password.length < 8) {
    throw ArgumentError(
      'Password must be at least 8 characters long.',
    );
  }
  if (password == '12345678') {
    throw ArgumentError('Password is too common.');
  }
  print('✅ Password accepted!');
}

void example4_challenge1ThePassword() {
  try {
    validatePassword('pass');
  } on ArgumentError catch (e) {
    print('❌ Validation Failed: ${e.message}');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): Challenge 2: The Alien Greenhouse
// ----------------------------------------------------------------------------
// class Thermostat {
//   double temperature = 70.0;
//   void setTemperature(double newTemp) {
//     // TODO 1: Prevent freezing!
//     // If newTemp is below 32.0,
//     // throw an ArgumentError.
//     // Message: "Temperature too low: Plants will freeze."
//
//     // TODO 2: Prevent overheating!
//     // If newTemp is above 105.0,
//     // throw an ArgumentError.
//     // Message: "Temperature too high: Plants will burn."
//
//     temperature = newTemp;
//     print('🌡️ Thermostat updated to $temperature°F.');
//   }
// }
//
// void main() {
//   var thermostat = Thermostat();
//
//   try {
//     // TODO 3: Try setting the temperature to 20.0.
//
//   } on ArgumentError catch (e) {
//     print('🚨 Warning: ${e.message}');
//   }
// }

// ----------------------------------------------------------------------------
// Example 5: Challenge 2: The Alien Greenhouse
// ----------------------------------------------------------------------------
class Thermostat {
  double temperature = 70.0;

  void setTemperature(double newTemp) {
    if (newTemp < 32.0) {
      throw ArgumentError(
        'Temperature too low: Plants will freeze.',
      );
    }

    if (newTemp > 105.0) {
      throw ArgumentError(
        'Temperature too high: Plants will burn.',
      );
    }
    temperature = newTemp;
    print('🌡️ Thermostat updated to $temperature°F.');
  }
}

void example5_challenge2TheAlien() {
  var thermostat = Thermostat();
  try {
    thermostat.setTemperature(20.0);
  } on ArgumentError catch (e) {
    print('🚨 Warning: ${e.message}');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): Challenge 3: The Online Store Checkout
// ----------------------------------------------------------------------------
// class ShoppingCart {
//   int itemCount = 0;
//   bool isCheckedOut = false;
//
//   void addItem(int amount) {
//     // TODO 1: Check the cart's state.
//     // If isCheckedOut is true, throw a StateError.
//     // Message: "Cannot add items: Cart has already checked out."
//
//     // TODO 2: Check the requested amount.
//     // If amount is less than 1, throw an ArgumentError.
//     // Message: "Must add at least 1 item."
//
//     itemCount += amount;
//     print('Added $amount items. Total in cart: $itemCount');
//   }
// }
//
// void main() {
//   var cart = ShoppingCart();
//
//   try {
//     cart.addItem(2);
//     cart.isCheckedOut = true;
//     print('🛒 Checkout completed.');
//
//     // TODO 3: Try adding one more item here.
//     // This should throw a StateError.
//
//   } on StateError catch (e) {
//     print('❌ State Error: ${e.message}');
//   } on ArgumentError catch (e) {
//     print('❌ Input Error: ${e.message}');
//   }
// }

// ----------------------------------------------------------------------------
// Example 6: Challenge 3: The Online Store Checkout
// ----------------------------------------------------------------------------
class ShoppingCart {
  int itemCount = 0;
  bool isCheckedOut = false;

  void addItem(int amount) {
    if (isCheckedOut) {
      throw StateError(
        'Cannot add items: Cart has already checked out.',
      );
    }

    if (amount < 1) {
      throw ArgumentError('Must add at least 1 item.');
    }

    itemCount += amount;
    print('Added $amount items. Total in cart: $itemCount');
  }
}

void example6_challenge3TheOnline() {
  var cart = ShoppingCart();

  try {
    cart.addItem(2);
    cart.isCheckedOut = true;
    print('🛒 Checkout completed.');

    cart.addItem(1);
  } on StateError catch (e) {
    print('❌ State Error: ${e.message}');
  } on ArgumentError catch (e) {
    print('❌ Input Error: ${e.message}');
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 82: The Enforcer: Throwing Exceptions to Enforce Business Rules');
  print('============================================================');

  print('\n--- Example 1: Recognize: The Rollercoaster Bouncer ---');
  example1_theRollercoasterBouncer();

  print('\n--- Example 2: Choosing the Right Exception ---');
  example2_choosingTheRightException();

  print('\n--- Example 3: Catching Exceptions in `main()` ---');
  example3_catchingExceptionsInMain();

  print('\n--- Example 4: Challenge 1: The Password Guard ---');
  example4_challenge1ThePassword();

  print('\n--- Example 5: Challenge 2: The Alien Greenhouse ---');
  example5_challenge2TheAlien();

  print('\n--- Example 6: Challenge 3: The Online Store Checkout ---');
  example6_challenge3TheOnline();
}
