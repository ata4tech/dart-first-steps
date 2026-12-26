// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 11 — Polymorphism: The Power of Flexibility
// Lesson:  Lesson 69: The Strict Rulebook: Understanding Interfaces in Dart
// Run:     dart run "Chapter 11 - Polymorphism – The Power of Flexibility/Lesson 69 - The Strict Rulebook - Understanding Interfaces in Dart.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 1. `extends` (The Family Bloodline)
// ----------------------------------------------------------------------------
// class Dog extends Animal

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 2. `implements` (The Job Contract)
// ----------------------------------------------------------------------------
// class Dog implements Guard

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Universal Rulebook
// ----------------------------------------------------------------------------
// 1. The Rulebook
abstract interface class Flyable {
  // Every class that implements Flyable must provide this method.
  void fly();
}

// 2. Three Unrelated Classes

class Bird implements Flyable {
  @override
  void fly() {
    print("The bird flaps its wings and takes off!");
  }
}

class Airplane implements Flyable {
  @override
  void fly() {
    print("The jet engines roar and the plane lifts off!");
  }
}

class Superhero implements Flyable {
  @override
  void fly() {
    print("The superhero flies through the sky!");
  }
}

void example1_recognizeTheUniversalRulebook() {
  // 3. Put all three objects in the same list.
  List<Flyable> skyObjects = [
    Bird(),
    Airplane(),
    Superhero()
  ];

  for (Flyable thing in skyObjects) {
    thing.fly();
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 🧠 Predict: The Multi-Contract Employee
// ----------------------------------------------------------------------------
// abstract interface class Attacker {
//   void attack();
// }
//
// abstract interface class Defender {
//   void defend();
// }
//
// // The SportsPlayer implements TWO interfaces!
// class SportsPlayer implements Attacker, Defender {
//   @override
//   void attack() {
//     print("The player attacks and moves toward the goal!");
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Code fragment / illustrative snippet): 🧠 Predict: The Multi-Contract Employee
// ----------------------------------------------------------------------------
// @override
// void defend() {
//   print("The player blocks the opponent's attack!");
// }

// ----------------------------------------------------------------------------
// Example 2: Mixing Family and Jobs (`extends` + `implements`)
// ----------------------------------------------------------------------------
abstract class Animal {
  String name;
  Animal(this.name);

  // All animals inherit this method.
  void eat() => print("$name is eating.");
}

// The Rulebook
abstract interface class Swimmable {
  void swim();
}

// SeaLion inherits from Animal and implements Swimmable.
class SeaLion extends Animal implements Swimmable {
  SeaLion(super.name);

  // We must provide this method to fulfill the contract.
  @override
  void swim() {
    print("$name dives into the cold ocean.");
  }
}

void example2_mixingFamilyAndJobs() {
  SeaLion leo = SeaLion("Leo");
  leo.eat();  // Inherited from Animal!
  leo.swim(); // Implemented to fulfill Swimmable!
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The `super` Trap
// ----------------------------------------------------------------------------
// super.eat();

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Checkout System
// ----------------------------------------------------------------------------
// // 1. The Rulebook (Interface)
// abstract interface class PaymentMethod {
//   void pay(double amount);
// }
//
// // 2. The Different Payment Methods
// class CreditCard implements PaymentMethod {
//   String cardNumber;
//   CreditCard(this.cardNumber);
//   // TODO 1: Implement the pay() method.
// }
//
// class PayPal implements PaymentMethod {
//   String emailAddress;
//   PayPal(this.emailAddress);
//   // TODO 2: Implement the pay() method.
// }
//
// // 3. The Shopping Cart
// class CheckoutCart {
//   // Accepts any object that implements PaymentMethod.
//   void checkout(PaymentMethod method, double price) {
//     print("Checking out...");
//     method.pay(price);
//     print("Order complete!\n");
//   }
// }
//
// void main() {
//   CheckoutCart cart = CheckoutCart();
//   CreditCard myCard = CreditCard("1234-5678-9012");
//   PayPal myPayPal = PayPal("alex@email.com");
//
//   // Both payment methods follow the same contract.
//   cart.checkout(myCard, 50.0);
//   cart.checkout(myPayPal, 25.0);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Code fragment / illustrative snippet): Check Your Answer
// ----------------------------------------------------------------------------
// @override
// void pay(double amount) {
//   // .substring(10) grabs the last 4 digits of the card number.
//   print(
//     "Charging \$$amount to card ending in${cardNumber.substring(10)}."
//   );
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Code fragment / illustrative snippet): Check Your Answer
// ----------------------------------------------------------------------------
// @override
// void pay(double amount) {
//   print(
//     "Redirecting to PayPal... \$$amount charged to $emailAddress."
//   );
// }

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 69: The Strict Rulebook: Understanding Interfaces in Dart');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Universal Rulebook ---');
  example1_recognizeTheUniversalRulebook();

  print('\n--- Example 2: Mixing Family and Jobs (`extends` + `implements`) ---');
  example2_mixingFamilyAndJobs();
}
