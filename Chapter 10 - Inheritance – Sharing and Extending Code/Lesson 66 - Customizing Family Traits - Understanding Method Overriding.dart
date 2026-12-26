// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 10 — Inheritance: Sharing and Extending Code
// Lesson:  Lesson 66: Customizing Family Traits: Understanding Method Overriding
// Run:     dart run "Chapter 10 - Inheritance – Sharing and Extending Code/Lesson 66 - Customizing Family Traits - Understanding Method Overriding.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: The Problem: The Generic Clone
// ----------------------------------------------------------------------------
class Animal {
  void eat() {
    print("This animal eats food.");
  }
}

class LionEx1 extends Animal {}

class Rabbit extends Animal {}

void example1_theProblemTheGeneric() {
  LionEx1 mufasa = LionEx1();
  Rabbit thumper = Rabbit();

  mufasa.eat();  // This animal eats food.
  thumper.eat(); // This animal eats food.
}

// ----------------------------------------------------------------------------
// Example 2: 👀 Recognize: The Custom Zoo
// ----------------------------------------------------------------------------
class AnimalEx2 {
  void eat() {
    print("This animal eats food.");
  }
}

class LionEx2 extends AnimalEx2 {
  // Give the inherited method a custom behavior
  @override
  void eat() {
    print("The lion roars and tears into a fresh steak!");
  }
}

class RabbitEx2 extends AnimalEx2 {
  // Give the rabbit its own version too
  @override
  void eat() {
    print("The rabbit quietly nibbles on a carrot.");
  }
}

class Fish extends AnimalEx2 {
  // No override here.
  // The Fish keeps the inherited eat() method.
}

void example2_recognizeTheCustomZoo() {
  LionEx2 mufasa = LionEx2();
  RabbitEx2 thumper = RabbitEx2();
  Fish nemo = Fish();

  mufasa.eat();
  thumper.eat();
  nemo.eat();
}

// ----------------------------------------------------------------------------
// Shared Declarations: Why Do We Use `@override`?
// ----------------------------------------------------------------------------
class Lion extends Animal {
  @override
  void eatt() {
    print("The lion eats a steak!");
  }
}

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: The Method Lookup Chain
// ----------------------------------------------------------------------------
class Vehicle {
  void honk() => print("Beep beep!");
}

class Car extends Vehicle {
  @override
  void honk() => print("Awoooooga!");
}

class ElectricCar extends Car {
  // No override here.
}

void example3_predictTheMethodLookup() {
  ElectricCar tesla = ElectricCar();
  tesla.honk();
}

// ----------------------------------------------------------------------------
// Example 4: Building on Top of the Parent (`super.`)
// ----------------------------------------------------------------------------
class Spaceship {
  void launch() {
    print("1. Main thrusters engaged.");
  }
}

class FighterJet extends Spaceship {
  @override
  void launch() {
    // 1. Run the Parent's launch method first
    super.launch();

    // 2. Add the FighterJet's special actions
    print("2. Weapons systems online.");
    print("3. Shields raised to maximum.");
  }
}

void example4_buildingOnTopOf() {
  FighterJet xwing = FighterJet();
  xwing.launch();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: LIST_ELEMENT_TYPE_NOT_ASSIGNABLE)): Why Not Just Invent New Names?
// ----------------------------------------------------------------------------
// void main() {
//   // Put different animals into one Animal List
//   List<Animal> myZoo = [Lion(), Rabbit(), Fish()];
//
//   print("=== FEEDING TIME ===");
//
//   // Send the same command to every animal
//   for (Animal creature in myZoo) {
//     creature.eat();
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Notification System
// ----------------------------------------------------------------------------
// class Notification {
//   void send() {
//     print("Preparing a notification...");
//   }
// }
//
// class EmailNotification extends Notification {
//   // TODO 1: Override send() to print:
//   // "Sending an email to the customer!"
// }
//
// class SMSNotification extends Notification {
//   // TODO 2: Override send().
//   // Call super.send() FIRST, then print:
//   // "Sending an SMS to the customer!"
// }
//
// void main() {
//   Notification basic = Notification();
//   EmailNotification email = EmailNotification();
//   SMSNotification sms = SMSNotification();
//
//   print("Sending General Notification:");
//   basic.send();
//
//   print("\nSending Email:");
//   email.send();
//
//   print("\nSending SMS:");
//   sms.send();
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// class EmailNotification extends Notification {
//   @override
//   void send() {
//     print("Sending an email to the customer!");
//   }
// }
//
// class SMSNotification extends Notification {
//   @override
//   void send() {
//     super.send();
//     print("Sending an SMS to the customer!");
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// List<Notification> notifications = [
//   Notification(),
//   EmailNotification(),
//   SMSNotification()
// ];

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// for (Notification notification in notifications) {
//   notification.send();
// }

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 66: Customizing Family Traits: Understanding Method Overriding');
  print('============================================================');

  print('\n--- Example 1: The Problem: The Generic Clone ---');
  example1_theProblemTheGeneric();

  print('\n--- Example 2: 👀 Recognize: The Custom Zoo ---');
  example2_recognizeTheCustomZoo();

  print('\n--- Example 3: 🧠 Predict: The Method Lookup Chain ---');
  example3_predictTheMethodLookup();

  print('\n--- Example 4: Building on Top of the Parent (`super.`) ---');
  example4_buildingOnTopOf();
}
