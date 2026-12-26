// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 11 — Polymorphism: The Power of Flexibility
// Lesson:  Lesson 67: The Universal Remote: Understanding Polymorphism
// Run:     dart run "Chapter 11 - Polymorphism – The Power of Flexibility/Lesson 67 - The Universal Remote - Understanding Polymorphism.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Problem: The Hard Way
// ----------------------------------------------------------------------------
// // THE HARD WAY (Without Polymorphism)
// void triggerAttack(dynamic hero) {
//   if (hero is Knight) {
//     hero.swingSword();
//   } else if (hero is Archer) {
//     hero.shootArrow();
//   } else if (hero is Scout) {
//     hero.throwDart();
//   }
// }

// ----------------------------------------------------------------------------
// Shared Declarations: Step 1: Create the Shared Parent Class
// ----------------------------------------------------------------------------
class Hero {
  void attack() {
    print("The hero attacks!");
  }
}

// ----------------------------------------------------------------------------
// Shared Declarations: Step 2: Give Each Character Its Own Attack
// ----------------------------------------------------------------------------
class Knight extends Hero {
  @override
  void attack() {
    print("The Knight swings a heavy broadsword!");
  }
}

class Archer extends Hero {
  @override
  void attack() {
    print("The Archer fires a flaming arrow!");
  }
}

class Scout extends Hero {
  @override
  void attack() {
    print("The Scout throws a sharp dart!");
  }
}

// ----------------------------------------------------------------------------
// Example 1: Step 3: Use One Command for Every Character
// ----------------------------------------------------------------------------
void example1_step3UseOne() {
  // A list that can hold different types of Heroes
  List<Hero> myParty = [Knight(), Archer(), Scout()];
  print("=== BATTLE STARTS ===");

  // Send the same command to every character
  for (Hero character in myParty) {
    character.attack();
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): What Just Happened?
// ----------------------------------------------------------------------------
// character.attack();

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Forgotten Override
// ----------------------------------------------------------------------------
class Animal {
  void speak() => print("Generic animal noise");
}

class Dog extends Animal {
  @override
  void speak() => print("Woof!");
}

class Fox extends Animal {
  // No override here!
}

void example2_predictTheForgottenOverride() {
  List<Animal> forest = [Dog(), Fox()];
  for (Animal creature in forest) {
    creature.speak();
  }
}

// ----------------------------------------------------------------------------
// Example 3: The Universal Function Parameter
// ----------------------------------------------------------------------------
// This function accepts any Hero object
void healCharacter(Hero patient) {
  print("First aid applied!");
}

void example3_theUniversalFunctionParameter() {
  Knight arthur = Knight();
  Scout robin = Scout();

  // The same function accepts both objects
  healCharacter(arthur);
  healCharacter(robin);
}

// ----------------------------------------------------------------------------
// Example 4: The Trap: The Hidden Methods
// ----------------------------------------------------------------------------
class HeroEx4 {
  void attack() => print("Attack!");
}

class KnightEx4 extends HeroEx4 {
  @override
  void attack() => print("Sword attack!");

  // A method that only the Knight class has
  void polishArmor() => print("Armor is shiny.");
}

void example4_theTrapTheHidden() {
  // A Knight object stored in a Hero variable
  HeroEx4 myCharacter = KnightEx4();
  myCharacter.attack(); // Works perfectly!

  // This causes a compile-time error:
  // myCharacter.polishArmor();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Trap: The Hidden Methods
// ----------------------------------------------------------------------------
// Hero myCharacter = Knight();

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: UNDEFINED_METHOD)): The Trap: The Hidden Methods
// ----------------------------------------------------------------------------
// void main() {
//   Hero myCharacter = Knight();
//   if (myCharacter is Knight) {
//     myCharacter.polishArmor(); // Works perfectly!
//   }
// }

// ----------------------------------------------------------------------------
// Example 5: ✍️ Write & Modify: The Payment Processor
// ----------------------------------------------------------------------------
// 1. The Universal Port (Parent)
class PaymentMethod {
  void processPayment(double amount) {
    print("Processing generic payment of \$$amount");
  }
}

// 2. The Specific Payment Methods (Children)
class CreditCard extends PaymentMethod {
  @override
  void processPayment(double amount) {
    // Credit cards add a $2 fee
    double total = amount + 2.0;
    print("Charging Credit Card: \$$total (includes \$2 fee)");
  }
}

class PayPal extends PaymentMethod {
  @override
  void processPayment(double amount) {
    print("Redirecting to PayPal... \$$amount charged successfully.");
  }
}

void example5_writeModifyThePayment() {
  print("=== CHECKOUT QUEUE ===");

  // 3. The Polymorphic List
  List<PaymentMethod> dailyTransactions = [
    CreditCard(),
    PayPal(),
    CreditCard()
  ];

  // 4. One loop processes every payment
  for (PaymentMethod payment in dailyTransactions) {
    payment.processPayment(50.0);
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 1: Run the Program
// ----------------------------------------------------------------------------
// payment.processPayment(50.0);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Add Another Payment Method
// ----------------------------------------------------------------------------
//     print("Gift Card applied: \$$amount deducted.");

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 67: The Universal Remote: Understanding Polymorphism');
  print('============================================================');

  print('\n--- Example 1: Step 3: Use One Command for Every Character ---');
  example1_step3UseOne();

  print('\n--- Example 2: 🧠 Predict: The Forgotten Override ---');
  example2_predictTheForgottenOverride();

  print('\n--- Example 3: The Universal Function Parameter ---');
  example3_theUniversalFunctionParameter();

  print('\n--- Example 4: The Trap: The Hidden Methods ---');
  example4_theTrapTheHidden();

  print('\n--- Example 5: ✍️ Write & Modify: The Payment Processor ---');
  example5_writeModifyThePayment();
}
