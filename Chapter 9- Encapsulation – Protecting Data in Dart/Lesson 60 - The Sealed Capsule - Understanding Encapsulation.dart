// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 9 — Encapsulation: Protecting Data in Dart
// Lesson:  Lesson 60: The Sealed Capsule: Understanding Encapsulation
// Run:     dart run "Chapter 9- Encapsulation – Protecting Data in Dart/Lesson 60 - The Sealed Capsule - Understanding Encapsulation.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lesson 60: The Sealed Capsule: Understanding Encapsulation
// ----------------------------------------------------------------------------
// myAccount.balance = 1000000;

// ----------------------------------------------------------------------------
// Reference Snippet (Multi-file privacy demonstration snippet): 👀 Recognize: Building the Glass Case
// ----------------------------------------------------------------------------
// // Inside human.dart
//
// class Human {
//   // The underscore makes this property private
//   int _numberOfArms = 2;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): 👀 Recognize: Building the Glass Case
// ----------------------------------------------------------------------------
// // Inside main.dart
//
// import 'human.dart';
//
// void main() {
//   Human frankenstein = Human();
//
//   // Error! This property is private to human.dart
//   frankenstein._numberOfArms = 5;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 1. The Getter (`get`): The Read-Only Window
// ----------------------------------------------------------------------------
// class Human {
//   int _numberOfArms = 2;
//
//   // Getter: Allows others to read the value
//   int get numberOfArms => _numberOfArms;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 1. The Getter (`get`): The Read-Only Window
// ----------------------------------------------------------------------------
// print(frankenstein.numberOfArms);

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 2. The Setter (`set`): The Security Guard
// ----------------------------------------------------------------------------
// class Human {
//   int _numberOfArms = 2;
//
//   // Getter: Allows others to read the value
//   int get numberOfArms => _numberOfArms;
//
//   // Setter: Checks the new value before updating it
//   set numberOfArms(int newAmount) {
//     if (newAmount >= 0 && newAmount <= 2) {
//       _numberOfArms = newAmount;
//     } else {
//       throw ArgumentError(
//         'A human can only have 0, 1, or 2 arms!',
//       );
//     }
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 2. The Setter (`set`): The Security Guard
// ----------------------------------------------------------------------------
// frankenstein.numberOfArms = 1;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 2. The Setter (`set`): The Security Guard
// ----------------------------------------------------------------------------
// frankenstein.numberOfArms = 5;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Part 3: Computed Getters (Live Math!)
// ----------------------------------------------------------------------------
// double area = 50;

// ----------------------------------------------------------------------------
// Example 1: Part 3: Computed Getters (Live Math!)
// ----------------------------------------------------------------------------
class Rectangle {
  double width;
  double height;

  Rectangle({
    required this.width,
    required this.height,
  });

  // Calculates the area whenever it is accessed
  double get area => width * height;
}

void example1_part3ComputedGetters() {
  Rectangle box = Rectangle(width: 10, height: 5);

  print(box.area); // Output: 50.0

  // Change the width
  box.width = 20;

  // The Getter calculates the new area
  print(box.area); // Output: 100.0
}

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Ultimate Bank Account
// ----------------------------------------------------------------------------
class BankAccount {
  // 1. Private properties
  final String _accountHolder;
  double _balance = 0.0;

  // Constructor
  BankAccount({required String accountHolder})
      : _accountHolder = accountHolder;

  // 2. Getters: Allow others to read the private data
  String get accountHolder => _accountHolder;
  double get balance => _balance;

  // 3. Computed Getter: Formats the balance
  String get formattedBalance =>
      '\$${_balance.toStringAsFixed(2)}';

  // 4. Safe method for depositing money
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print('Deposited \$$amount. New Balance: $formattedBalance');
    } else {
      print('Rejected: Deposit must be positive.');
    }
  }

  // Safe method for withdrawing money
  void withdraw(double amount) {
    if (amount <= 0) {
      print('Rejected: Withdrawal must be positive.');
      return;
    }

    if (amount > _balance) {
      print('Rejected: Insufficient funds!');
      return;
    }

    _balance -= amount;
    print('Withdrew \$$amount. Remaining: $formattedBalance');
  }
}

void example2_writeModifyTheUltimate() {
  print('=== International Bank ===');

  BankAccount safeAccount = BankAccount(
    accountHolder: 'Alice',
  );

  // Read the account holder's name
  print('Welcome, ${safeAccount.accountHolder}.');

  // Use the safe methods to manage the money
  safeAccount.deposit(500);
  safeAccount.withdraw(100);

  // Try to withdraw more money than the account contains
  safeAccount.withdraw(1000);

  // Try uncommenting this line to test the protection!
  // safeAccount._balance = 1000000;
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Test the Protection
// ----------------------------------------------------------------------------
// safeAccount._balance = 1000000;

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 60: The Sealed Capsule: Understanding Encapsulation');
  print('============================================================');

  print('\n--- Example 1: Part 3: Computed Getters (Live Math!) ---');
  example1_part3ComputedGetters();

  print('\n--- Example 2: ✍️ Write & Modify: The Ultimate Bank Account ---');
  example2_writeModifyTheUltimate();
}
