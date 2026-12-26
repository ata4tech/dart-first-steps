// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 9 — Encapsulation: Protecting Data in Dart
// Lesson:  Lesson 63: The Constructor Shortcut: Creating Objects with Initializing Formal Parameters
// Run:     dart run "Chapter 9- Encapsulation – Protecting Data in Dart/Lesson 63 - The Constructor Shortcut - Creating Objects with Initializing Formal Parameters.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Problem: Repeating the Same Assignments
// ----------------------------------------------------------------------------
// class Robot {
//   String name;
//   int armor;
//   String laserColor;
//
//   // The Standard Constructor (using an initializer list)
//   Robot(String name, int armor, String laserColor)
//       : name = name,
//         armor = armor,
//         laserColor = laserColor;
// }

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Constructor Shortcut
// ----------------------------------------------------------------------------
class Robot {
  String name;
  int armor;
  String laserColor;

  // The Teleporter Shortcut!
  Robot(this.name, this.armor, this.laserColor);
}

void example1_recognizeTheConstructorShortcut() {
  // Create a robot and initialize its properties
  Robot defender = Robot('Aegis', 100, 'Blue');
  print('${defender.name} is ready with ${defender.armor} armor!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): How Does the Shortcut Work?
// ----------------------------------------------------------------------------
// Robot(this.name, this.armor, this.laserColor);

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Empty Bouncer
// ----------------------------------------------------------------------------
class Alien {
  String species;
  int tentacles;

  // The shortcut constructor
  Alien(this.species, this.tentacles);
}

void example2_predictTheEmptyBouncer() {
  Alien boss = Alien('Zorgon', -50);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Error demonstration snippet): The Master Blueprint: Bringing It All Together
// ----------------------------------------------------------------------------
// class Hovercar {
//   // 1. Private properties
//   String _brand;
//   double _speed;
//
//   // 2. Constructor: Initialize the properties
//   Hovercar(this._brand, this._speed);
//
//   // 3. Getters: Allow safe reading
//   String get brand => _brand;
//   double get speed => _speed;
//
//   // 4. Setter: Control changes to the speed
//   set speed(double value) {
//     if (value >= 0 && value <= 300) {
//       _speed = value;
//     } else {
//       print('Engine Error: Speed must be between 0 and 300 km/h.');
//     }
//   }
//
//   // 5. Computed Getter: Check whether the car is moving
//   bool get isMoving => _speed > 0;
//
//   // 6. Method: Perform an emergency stop
//   void emergencyStop() {
//     print('EMERGENCY BRAKES ENGAGED!');
//     _speed = 0;
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Smart Bank
// ----------------------------------------------------------------------------
// class BankAccount {
//   // Private properties
//   String _owner = '';
//   double _balance = 0.0;
//
//   // TODO 1: Write a shortcut constructor to initialize both properties!
//
//   // TODO 2: Write two Getters using => to read the owner and balance!
//
//   // TODO 3: Write a Setter for 'owner' to clean up the name!
//   // Hint: Use value.trim() to remove extra spaces.
//   // Only save the name if it isn't empty.
//
//   // TODO 4: Write a deposit() method that adds money.
//   // Only accept amounts greater than 0!
// }
//
// void main() {
//   // Create a bank account
//   BankAccount myAccount = BankAccount('Alice', 100.0);
//
//   print('Owner: ${myAccount.owner}');
//   print('Balance: \$${myAccount.balance}');
//
//   // Change the owner's name
//   myAccount.owner = '   Alice Smith   ';
//   print('Updated Owner: ${myAccount.owner}');
//
//   // Deposit money
//   myAccount.deposit(50.0);
//   print('New Balance: \$${myAccount.balance}');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Code fragment / illustrative snippet): Check Your Answer!
// ----------------------------------------------------------------------------
//   // 1. The Shortcut Constructor
//   BankAccount(this._owner, this._balance);
//
//   // 2. The Getters
//   String get owner => _owner;
//   double get balance => _balance;
//
//   // 3. The Setter
//   set owner(String value) {
//     String cleanedName = value.trim();
//
//     if (cleanedName.isNotEmpty) {
//       _owner = cleanedName;
//     }
//   }
//
//   // 4. The deposit() Method
//   void deposit(double amount) {
//     if (amount > 0) {
//       _balance += amount;
//     }
//   }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 1: Run It
// ----------------------------------------------------------------------------
// myAccount.owner = '   Alice Smith   ';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Improve It
// ----------------------------------------------------------------------------
// BankAccount(this._owner, this._balance);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Improve It
// ----------------------------------------------------------------------------
// BankAccount('Hacker', -500.0);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 63: The Constructor Shortcut: Creating Objects with Initializing Formal Parameters');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Constructor Shortcut ---');
  example1_recognizeTheConstructorShortcut();

  print('\n--- Example 2: 🧠 Predict: The Empty Bouncer ---');
  example2_predictTheEmptyBouncer();
}
