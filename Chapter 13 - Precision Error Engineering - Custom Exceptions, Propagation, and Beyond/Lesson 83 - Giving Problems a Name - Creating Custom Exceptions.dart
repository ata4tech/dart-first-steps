// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 13 — Precision Error Engineering: Custom Exceptions, Propagation, and Beyond
// Lesson:  Lesson 83: Giving Problems a Name: Creating Custom Exceptions
// Run:     dart run "Chapter 13 - Precision Error Engineering - Custom Exceptions, Propagation, and Beyond/Lesson 83 - Giving Problems a Name - Creating Custom Exceptions.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Shared Declarations: 👀 Recognize: The Custom Blueprints
// ----------------------------------------------------------------------------
// Alarm 1: The Out of Ammo Alarm
class OutOfAmmoException implements Exception {
  // Store a message describing the problem
  final String message;

  OutOfAmmoException(this.message);

  // Customize how the exception is displayed
  @override
  String toString() => "🚨 AMMO DEPLETED: $message";
}

// Alarm 2: The Jammed Weapon Alarm
class WeaponJammedException implements Exception {
  final String message;

  WeaponJammedException(this.message);
  @override
  String toString() => "🔧 WEAPON MALFUNCTION: $message";
}

// ----------------------------------------------------------------------------
// Shared Declarations: Throwing a Custom Alarm
// ----------------------------------------------------------------------------
class PlasmaRifle {
  int ammo = 0;
  bool isJammed = true;

  void pullTrigger() {
    // Guard Clause 1: Check whether the weapon is jammed
    if (isJammed) {
      throw WeaponJammedException(
        "The plasma coil is overheated!",
      );
    }
    // Guard Clause 2: Check whether there is enough ammo
    if (ammo <= 0) {
      throw OutOfAmmoException(
        "Please reload the weapon!",
      );
    }
    print("💥 PEW! PEW!");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Throwing a Custom Alarm
// ----------------------------------------------------------------------------
// throw WeaponJammedException("The plasma coil is overheated!");

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Specialized Catching Nets
// ----------------------------------------------------------------------------
void example1_predictTheSpecializedCatching() {
  PlasmaRifle myGun = PlasmaRifle();
  try {
    print("Attempting to fire...");
    myGun.pullTrigger();

  } on OutOfAmmoException catch (e) {
    print("Auto-Reloading! ($e)");

  } on WeaponJammedException catch (e) {
    print("Running cool-down sequence! ($e)");

  } catch (e) {
    // Backup net: catches any other exception
    print("Unknown Error: $e");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Secure Login System
// ----------------------------------------------------------------------------
// // 1. Build the first custom exception
// class UserNotFoundException implements Exception {
//   final String message;
//
//   UserNotFoundException(this.message);
//   @override
//   String toString() => "👤 User Error: $message";
// }
// // TODO 1: Build the WrongPasswordException class!
// // Remember to:
// // - Implement Exception
// // - Add a message property
// // - Create a constructor
// // - Override toString()
//
// // 2. The Login System
// void login(String email, String password) {
//   const String validEmail = "player@game.com";
//   const String validPass = "dragon123";
//
//   // TODO 2: Check whether the email is incorrect.
//   // If it doesn't match validEmail, throw UserNotFoundException.
//
//   // TODO 3: Check whether the password is incorrect.
//   // If it doesn't match validPass, throw WrongPasswordException.
//   print("✅ Login successful! Welcome back!");
// }
// void main() {
//   print("=== GAME LOGIN ===");
//
//   // 3. The Specialized Safety Nets
//   try {
//     // TODO 4: Call login() using:
//     // "player@game.com" and "wrong_password"
//   } on UserNotFoundException catch (e) {
//     print("Handling: Would you like to create a new account?");
//     print(e);
//
//   } on WrongPasswordException catch (e) {
//     print("Handling: Would you like to reset your password?");
//     print(e);
//
//   } catch (e) {
//     print("Handling: Unknown system failure.");
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Error demonstration snippet): Check Your Answer
// ----------------------------------------------------------------------------
// class WrongPasswordException implements Exception {
//   final String message;
//
//   WrongPasswordException(this.message);
//   @override
//   String toString() => "🔑 Security Error: $message";
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// if (email != validEmail) {
//   throw UserNotFoundException(
//     "No account found for $email.",
//   );
// }
// if (password != validPass) {
//   throw WrongPasswordException(
//     "Incorrect password provided.",
//   );
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// login("player@game.com", "wrong_password");

// ----------------------------------------------------------------------------
// Exercise Solution: Complete Solution
// ----------------------------------------------------------------------------
// 1. Custom Exceptions
class UserNotFoundException implements Exception {
  final String message;

  UserNotFoundException(this.message);
  @override
  String toString() => "👤 User Error: $message";
}

class WrongPasswordException implements Exception {
  final String message;
  WrongPasswordException(this.message);

  @override
  String toString() => "🔑 Security Error: $message";
}

// 2. The Login System
void login(String email, String password) {
  const String validEmail = "player@game.com";
  const String validPass = "dragon123";

  if (email != validEmail) {
    throw UserNotFoundException(
      "No account found for $email.",
    );
  }

  if (password != validPass) {
    throw WrongPasswordException(
      "Incorrect password provided.",
    );
  }
  print("✅ Login successful! Welcome back!");
}

void example2_completeSolutionSolution() {
  print("=== GAME LOGIN ===");

  try {
    login("player@game.com", "wrong_password");

  } on UserNotFoundException catch (e) {
    print("Handling: Would you like to create a new account?");
    print(e);

  } on WrongPasswordException catch (e) {
    print("Handling: Would you like to reset your password?");
    print(e);

  } catch (e) {
    print("Handling: Unknown system failure.");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// login("hacker@game.com", "wrong_password");

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 83: Giving Problems a Name: Creating Custom Exceptions');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Specialized Catching Nets ---');
  example1_predictTheSpecializedCatching();

  print('\n--- Exercise Solution: Complete Solution ---');
  example2_completeSolutionSolution();
}
