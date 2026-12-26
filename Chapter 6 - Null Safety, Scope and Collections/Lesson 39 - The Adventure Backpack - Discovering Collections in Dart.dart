// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 39: The Adventure Backpack: Discovering Collections in Dart
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 39 - The Adventure Backpack - Discovering Collections in Dart.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: The Trap: The Sticky Note Nightmare
// ----------------------------------------------------------------------------
void example1_theTrapTheSticky() {
  String item1 = 'Water Bottle';
  String item2 = 'Iron Sword';
  String item3 = 'Treasure Map';
  String item4 = 'Dragon Scale';
  String item5 = 'Gold Coin';

  print(item1);
  print(item2);
  print(item3);
  print(item4);
  print(item5);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The Organized Container
// ----------------------------------------------------------------------------
// String hero1 = 'Batman';
// String hero2 = 'Superman';
// String hero3 = 'Flash';

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 39: The Adventure Backpack: Discovering Collections in Dart');
  print('============================================================');

  print('\n--- Example 1: The Trap: The Sticky Note Nightmare ---');
  example1_theTrapTheSticky();
}
