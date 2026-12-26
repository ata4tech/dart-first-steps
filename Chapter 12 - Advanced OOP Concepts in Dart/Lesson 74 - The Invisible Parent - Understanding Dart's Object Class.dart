// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 12 — Advanced OOP Concepts in Dart
// Lesson:  Lesson 74: The Invisible Parent: Understanding Dart's `Object` Class
// Run:     dart run "Chapter 12 - Advanced OOP Concepts in Dart/Lesson 74 - The Invisible Parent - Understanding Dart's Object Class.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Lesson 74: The Invisible Parent: Understanding Dart's `Object` Class
// ----------------------------------------------------------------------------
// class Robot {
//   String name = "R2";
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Lesson 74: The Invisible Parent: Understanding Dart's `Object` Class
// ----------------------------------------------------------------------------
// class Robot extends Object {
//   String name = "R2";
// }

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Useless Print Statement
// ----------------------------------------------------------------------------
class Spaceship {
  String name = "Apollo";
  int lasers = 4;
}

void example1_predictTheUselessPrint() {
  Spaceship ship = Spaceship();

  // What happens when we print the entire object?
  print(ship);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Useless Print Statement
// ----------------------------------------------------------------------------
// Instance of "Spaceship"

// ----------------------------------------------------------------------------
// Example 2: 👀 Recognize: The Beautiful Print Statement
// ----------------------------------------------------------------------------
class SpaceshipEx2 {
  String name;
  int lasers;

  SpaceshipEx2(this.name, this.lasers);

  // Replace the inherited toString() method
  @override
  String toString() => "Spaceship(Name: $name | Lasers: $lasers)";
}

void example2_recognizeTheBeautifulPrint() {
  SpaceshipEx2 ship1 = SpaceshipEx2("Apollo", 4);
  SpaceshipEx2 ship2 = SpaceshipEx2("Explorer", 0);

  // Print the objects directly!
  print(ship1); // Spaceship(Name: Apollo | Lasers: 4)
  print(ship2); // Spaceship(Name: Explorer | Lasers: 0)
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Upgrading Equality (`==`)
// ----------------------------------------------------------------------------
// print(10 == 10); // true

// ----------------------------------------------------------------------------
// Example 3: Upgrading Equality (`==`)
// ----------------------------------------------------------------------------
class Ninja {
  String name;
  Ninja(this.name);
}

void example3_upgradingEquality() {
  Ninja ninja1 = Ninja("Ryu");
  Ninja ninja2 = Ninja("Ryu");

  // Are these two ninjas equal?
  print(ninja1 == ninja2);
}

// ----------------------------------------------------------------------------
// Example 4: The Formula for Value Equality
// ----------------------------------------------------------------------------
class NinjaEx4 {
  String name;
  NinjaEx4(this.name);

  // 1. Override the == operator
  @override
  bool operator ==(Object other) {
    // Step A: Are both references pointing to the same object?
    if (identical(this, other)) return true;

    // Step B: Is the other object also a Ninja?
    if (other is! NinjaEx4) return false;

    // Step C: Do both Ninja objects have the same name?
    return name == other.name;
  }

  // 2. Override hashCode as well
  @override
  int get hashCode => name.hashCode;
}

void example4_theFormulaForValue() {
  NinjaEx4 ninja1 = NinjaEx4("Ryu");
  NinjaEx4 ninja2 = NinjaEx4("Ryu");

  // Now they are considered equal!
  print(ninja1 == ninja2); // true
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Must We Override `hashCode` Too?
// ----------------------------------------------------------------------------
// @override
// int get hashCode => name.hashCode;

// ----------------------------------------------------------------------------
// Example 5: The Universal Container (`List<Object>`)
// ----------------------------------------------------------------------------
class SpaceshipEx5 {
  String name;
  int lasers;
  SpaceshipEx5(this.name, this.lasers);

  @override
  String toString() => "Spaceship: $name | Lasers: $lasers";
}

void example5_theUniversalContainerList() {
  // A list that can hold different non-null objects
  List<Object> mixedBag = [
    "Hello World",
    42,
    SpaceshipEx5("Apollo", 4)
  ];

  for (Object item in mixedBag) {
    print(item);
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Difference Between `Object` and `dynamic`
// ----------------------------------------------------------------------------
// List<Object> items = ["Hello", 42];

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Difference Between `Object` and `dynamic`
// ----------------------------------------------------------------------------
// items[0].bark();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Difference Between `Object` and `dynamic`
// ----------------------------------------------------------------------------
// Object item = items[0];
// if (item is String) {
//   print(item.toUpperCase());
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Collectible Card
// ----------------------------------------------------------------------------
// class PlayingCard {
//   final String title;
//   final int power;
//
//   PlayingCard(this.title, this.power);
//
//   // TODO 1: Override toString() using =>
//   // Format: Card: [title] | Power: [power]
//
//
//   // TODO 2: Override the == operator
//   @override
//   bool operator ==(Object other) {
//     // Step A: Are they the exact same object?
//     if (identical(this, other)) return true;
//
//     // Step B: Is the other object a PlayingCard?
//     // Use the 'is!' keyword!
//
//     // Step C: Compare BOTH the title and the power
//     return title == other.title && power == other.power;
//   }
//
//   // Combine both properties into one hash code
//   @override
//   int get hashCode => Object.hash(title, power);
// }
//
// void main() {
//   PlayingCard card1 = PlayingCard("Silver Shield", 10);
//   PlayingCard card2 = PlayingCard("Silver Shield", 10);
//   PlayingCard card3 = PlayingCard("Golden Crown", 3);
//
//   // TODO 4: Print card1
//
//   // TODO 5: Check whether card1 == card2
//
//   // TODO 6: Check whether card1 == card3
//
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Code fragment / illustrative snippet): Check Your Answer
// ----------------------------------------------------------------------------
// @override
// String toString() => "Card: $title | Power: $power";

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// if (other is! PlayingCard) return false;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// print(card1);
// print(card1 == card2);
// print(card1 == card3);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 74: The Invisible Parent: Understanding Dart\'s `Object` Class');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Useless Print Statement ---');
  example1_predictTheUselessPrint();

  print('\n--- Example 2: 👀 Recognize: The Beautiful Print Statement ---');
  example2_recognizeTheBeautifulPrint();

  print('\n--- Example 3: Upgrading Equality (`==`) ---');
  example3_upgradingEquality();

  print('\n--- Example 4: The Formula for Value Equality ---');
  example4_theFormulaForValue();

  print('\n--- Example 5: The Universal Container (`List<Object>`) ---');
  example5_theUniversalContainerList();
}
