// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 7: Locking the Box: Understanding `const` and `final`
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 7 - Locking the Box - Understanding const and final.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): `const`: The Diamond Box (Fixed in Advance)
// ----------------------------------------------------------------------------
// const String appName = 'Galaxy Quest';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): `const`: The Diamond Box (Fixed in Advance)
// ----------------------------------------------------------------------------
// print(appName);

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): `const`: The Diamond Box (Fixed in Advance)
// ----------------------------------------------------------------------------
// const String appName = 'Galaxy Quest';
// appName = 'Alien Invasion'; // Error!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Rule of `const`: Known in Advance
// ----------------------------------------------------------------------------
// const int daysInWeek = 7;
// const String country = 'Egypt';
// const double piValue = 3.14;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Meet `final`: The Concrete Box
// ----------------------------------------------------------------------------
// // Imagine the player entered 'Bahaa'.
// final String playerName = 'Bahaa';

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Meet `final`: The Concrete Box
// ----------------------------------------------------------------------------
// final String playerName = 'Bahaa';
// playerName = 'Yasmine'; // Error!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Do We Have Both?
// ----------------------------------------------------------------------------
// final int currentYear = DateTime.now().year;

// ----------------------------------------------------------------------------
// Example 1: ✍️ Write & Modify: Putting It All Together
// ----------------------------------------------------------------------------
void example1_writeModifyPuttingIt() {
  // 1. Fixed values (known before the program starts)
  const String appName = 'MyCoolApp';
  const int daysInWeek = 7;

  // 2. A value discovered while the program runs
  final int currentYear = DateTime.now().year;

  // 3. A value that can change
  var score = 10;

  // The player earns more points!
  score = 20;

  // Display all the values
  print('App: $appName');
  print('Days in a week: $daysInWeek');
  print('Current year: $currentYear');
  print('Player Score: $score');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Test the `const` Lock! 🚨
// ----------------------------------------------------------------------------
// daysInWeek = 8;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 3: Test the `final` Lock! 🚨
// ----------------------------------------------------------------------------
// currentYear = 2050;

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 7: Locking the Box: Understanding `const` and `final`');
  print('============================================================');

  print('\n--- Example 1: ✍️ Write & Modify: Putting It All Together ---');
  example1_writeModifyPuttingIt();
}
