// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 12 — Advanced OOP Concepts in Dart
// Lesson:  Lesson 78: The Flexible Data Box: Understanding Generics
// Run:     dart run "Chapter 12 - Advanced OOP Concepts in Dart/Lesson 78 - The Flexible Data Box - Understanding Generics.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Lesson 78: The Flexible Data Box: Understanding Generics
// ----------------------------------------------------------------------------
// class IntBox {
//   final int content;
//   IntBox(this.content);
// }
//
// class StringBox {
//   final String content;
//   StringBox(this.content);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Part 1: The Type Parameter Slot (`<T>`)
// ----------------------------------------------------------------------------
// class Box<T> {
//   // T is a placeholder for a data type.
// }

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Universal Box
// ----------------------------------------------------------------------------
// 1. Add the type parameter <T> to the class.
class Box<T> {
  // 2. T represents the type of the content.
  final T content;
  const Box(this.content);

  // 3. Return a value of the same type.
  T openBox() {
    print('Opening the box... found $content!');
    return content;
  }
}

void example1_recognizeTheUniversalBox() {
  // Create a box that holds integers.
  Box<int> goldCoins = Box<int>(500);

  // Create another box that holds strings.
  Box<String> secretMessage = Box<String>('Your order is ready!');

  goldCoins.openBox();
  secretMessage.openBox();
}

// ----------------------------------------------------------------------------
// Example 2: Part 2: Shape-Shifting Functions
// ----------------------------------------------------------------------------
// T before the function name is the return type.
// <T> declares the type parameter.
// T item means the parameter must have that type.

T displayAndReturn<T>(T item) {
  print('Processing $item...');
  print('Value returned successfully!');
  return item;
}

void example2_part2ShapeShifting() {
  // Create a copy of a String.
  String returnedText = displayAndReturn<String>('Product Code 99');

  // Create a copy of an int.
  int returnedNumber = displayAndReturn<int>(99);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Invisible Helper (Type Inference)
// ----------------------------------------------------------------------------
// // Dart sees 100.5 and determines that T is double.
// double clonedHealth = displayAndReturn(100.5);

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: TYPE_ARGUMENT_NOT_MATCHING_BOUNDS)): 🧠 Predict: The Bouncer (`extends`)
// ----------------------------------------------------------------------------
// // T must be num or a type that extends num.
// class Calculator<T extends num> {
//   final T value;
//   Calculator(this.value);
//
//   num doubleIt() => value * 2;
// }
//
// void main() {
//   Calculator<int> wholeMath = Calculator<int>(10);
//   Calculator<double> decimalMath = Calculator<double>(5.5);
//
//   // This type is not allowed!
//   Calculator<String> wordMath = Calculator<String>('Hello');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Two-Slot Vault
// ----------------------------------------------------------------------------
// // 1. Create two type parameters: K and V.
// class HighScoreVault<K, V> {
//   final K playerInitials;
//   final V score;
//   const HighScoreVault(this.playerInitials, this.score);
//
//   void displayRecord() {
//     print('Record: [$playerInitials] -> $score');
//   }
// }
//
// void main() {
//   print('=== ARCADE HALL OF FAME ===');
//
//   // TODO 1: Create a vault using <String, int>.
//   // Pass in "ALX" and 99500.
//
//   // TODO 2: Create another vault using <int, bool>.
//   // Pass in 1 and true.
// }

// ----------------------------------------------------------------------------
// Shared Declarations: ✍️ Write &amp; Modify: The Two-Slot Vault (Starter Helper Declarations)
// ----------------------------------------------------------------------------
// 1. Create two type parameters: K and V.
class HighScoreVault<K, V> {
  final K playerInitials;
  final V score;
  const HighScoreVault(this.playerInitials, this.score);

  void displayRecord() {
    print('Record: [$playerInitials] -> $score');
  }
}

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer
// ----------------------------------------------------------------------------
void example3_checkYourAnswerSolution() {
  print('=== ARCADE HALL OF FAME ===');

  // 1. Store a player's initials and score.
  HighScoreVault<String, int> topScore =
      HighScoreVault<String, int>('ALX', 99500);
  topScore.displayRecord();

  // 2. Store a player number and game completion status.
  HighScoreVault<int, bool> gameBeaten =
      HighScoreVault<int, bool>(1, true);

  gameBeaten.displayRecord();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): Step 2: Modify it
// ----------------------------------------------------------------------------
// class HighScoreVault<K, V> {

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): Step 2: Modify it
// ----------------------------------------------------------------------------
// class HighScoreVault<K extends String, V extends num> {

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 1. The List (`List<T>`)—The Ordered Lockers
// ----------------------------------------------------------------------------
// // This list is designed to hold Strings only.
// List<String> inventory = [
//   'Notebook',
//   'Water Bottle',
//   'Desk Lamp'
// ];
//
// // Access an item using its index.
// print(inventory[0]); // Output: Iron Sword
//
// // This would cause a compile-time error because 99 is an int.
// // inventory.add(99);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 2. The Set (`Set<T>`)—The VIP Club
// ----------------------------------------------------------------------------
// // This Set stores unique Strings.
// Set<String> unlockedLevels = {
//   'Forest',
//   'Cave',
//   'Castle'
// };
//
// // Try to add "Cave" again.
// unlockedLevels.add('Cave');
//
// // The duplicate is not added.
// print(unlockedLevels);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 3. The Map (`Map<K, V>`)—The Filing Cabinet
// ----------------------------------------------------------------------------
// // Keys are Strings, and values are integers.
// Map<String, int> playerScores = {
//   'Alex': 9500,
//   'Sam': 12000,
//   'Jordan': 8400
// };
//
// // Use a key to access its associated value.
// print(playerScores['Sam']); // Output: 12000

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 78: The Flexible Data Box: Understanding Generics');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Universal Box ---');
  example1_recognizeTheUniversalBox();

  print('\n--- Example 2: Part 2: Shape-Shifting Functions ---');
  example2_part2ShapeShifting();

  print('\n--- Exercise Solution: Check Your Answer ---');
  example3_checkYourAnswerSolution();
}
