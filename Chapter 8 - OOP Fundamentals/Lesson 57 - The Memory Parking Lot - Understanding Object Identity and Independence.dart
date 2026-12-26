// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 8 — OOP Fundamentals
// Lesson:  Lesson 57: The Memory Parking Lot: Understanding Object Identity and Independence
// Run:     dart run "Chapter 8 - OOP Fundamentals/Lesson 57 - The Memory Parking Lot - Understanding Object Identity and Independence.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Private Files
// ----------------------------------------------------------------------------
class Human {
  final String name;
  final double height;

  // Each Human object receives its own name and height.
  Human({required this.name, required this.height});

  // Both objects can use this same method.
  void readHeight() {
    print("My height is $height meters.");
  }
}

void example1_recognizeThePrivateFiles() {
  // Create the first Human object.
  Human mohammed = Human(name: "Mohammed", height: 1.80);

  // Create a second, independent Human object.
  Human jed = Human(name: "Jed", height: 1.75);

  mohammed.readHeight(); // Output: My height is 1.8 meters.
  jed.readHeight();      // Output: My height is 1.75 meters.
}

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Bank Vault
// ----------------------------------------------------------------------------
class BankAccount {
  // 1. Permanent information
  final String owner;
  final String accountNumber;

  // 2. Information that can change
  double balance;
  String currency;

  // The Constructor
  BankAccount({
    required this.owner,
    required this.accountNumber,
    required this.balance,
    this.currency = "USD",
  });

  void showBalance() {
    print("$owner's Account [$accountNumber]: $balance $currency");
  }

  void deposit(double amount) {
    // Prevent negative or zero deposits.
    if (amount > 0) {
      balance += amount;
      print("Deposited $amount. New balance: $balance");
    } else {
      print("❌ Deposit failed: Amount must be positive.");
    }
  }

  void withdraw(double amount) {
    // Prevent negative or zero withdrawals.
    if (amount <= 0) {
      print("❌ Withdrawal failed: Amount must be positive.");
      return;
    }

    // Check whether the account has enough money.
    if (balance - amount < 0) {
      print("❌ Withdrawal failed: Insufficient funds!");
      return;
    }

    // Complete the withdrawal.
    balance -= amount;
    print("Withdrew $amount. Remaining balance: $balance");
  }
}

void example2_writeModifyTheBank() {
  BankAccount mohammed = BankAccount(
    owner: "Mohammed",
    accountNumber: "ACC-001",
    balance: 500.0,
  );
  mohammed.showBalance();

  // Test the transaction rules.
  mohammed.deposit(-50);  // Fails: negative amount.
  mohammed.withdraw(1000); // Fails: insufficient funds.
  mohammed.withdraw(100); // Succeeds.
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
// BankAccount jed = BankAccount(
//   owner: "Jed",
//   accountNumber: "ACC-002",
//   balance: 100.0,
// );
//
// jed.deposit(1000);
// print("\n--- FINAL ACCOUNT BALANCES ---");
// mohammed.showBalance();
// jed.showBalance();

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: The Clamp Trick (`.clamp()`)
// ----------------------------------------------------------------------------
class Player {
  double health = 100.0;

  void takeDamage(double damage) {
    // Keep health between 0.0 and 100.0.
    health = (health - damage).clamp(0.0, 100.0);
  }
}

void example3_predictTheClampTrick() {
  Player hero = Player();
  hero.takeDamage(150.0);
  print("Hero Health: ${hero.health}");
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 57: The Memory Parking Lot: Understanding Object Identity and Independence');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Private Files ---');
  example1_recognizeThePrivateFiles();

  print('\n--- Example 2: ✍️ Write & Modify: The Bank Vault ---');
  example2_writeModifyTheBank();

  print('\n--- Example 3: 🧠 Predict: The Clamp Trick (`.clamp()`) ---');
  example3_predictTheClampTrick();
}
