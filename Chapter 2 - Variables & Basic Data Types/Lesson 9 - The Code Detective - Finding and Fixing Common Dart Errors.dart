// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 9: The Code Detective: Finding and Fixing Common Dart Errors
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 9 - The Code Detective - Finding and Fixing Common Dart Errors.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional syntax error demonstration (unclosed string)): 👀 Recognize: The Tiny Clue
// ----------------------------------------------------------------------------
// void main() {
//   String explorerName = 'Nova;
//   print(explorerName);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Suspect 1: Missing or Mismatched Quotes
// ----------------------------------------------------------------------------
// String alienPlanet = Mars; // Error!

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Suspect 1: Missing or Mismatched Quotes
// ----------------------------------------------------------------------------
// String starship = "Falcon'; // Error!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Suspect 1: Missing or Mismatched Quotes
// ----------------------------------------------------------------------------
// String alienPlanet = 'Mars';
// String starship = 'Falcon';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Crash
// ----------------------------------------------------------------------------
// int shieldPower = '100';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Crash
// ----------------------------------------------------------------------------
// int shieldPower = 100;

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Suspect 3: Nametag Typos
// ----------------------------------------------------------------------------
// int laserAmmo = 50;
// print(laserammo); // Error!

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Suspect 3: Nametag Typos
// ----------------------------------------------------------------------------
// int laser ammo = 50; // Error!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Suspect 3: Nametag Typos
// ----------------------------------------------------------------------------
// int laserAmmo = 50;
// print(laserAmmo);

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Suspect 4: Time Travel (Using a Variable Before Declaring It)
// ----------------------------------------------------------------------------
// void main() {
//   print(robotName); // Error!
//   String robotName = 'Clank';
// }

// ----------------------------------------------------------------------------
// Example 1: Suspect 4: Time Travel (Using a Variable Before Declaring It)
// ----------------------------------------------------------------------------
void example1_suspect4TimeTravel() {
  String robotName = 'Clank';
  print(robotName);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Suspect 5: The Silent Variable
// ----------------------------------------------------------------------------
// String gem = 'Ruby';
// print('I found a gem!');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Suspect 5: The Silent Variable
// ----------------------------------------------------------------------------
// String gem = 'Ruby';
// print('I found a $gem!');

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Suspect 6: Hacking the Locked Box
// ----------------------------------------------------------------------------
// final String questItem = 'Golden Key';
// questItem = 'Silver Key'; // Error!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Suspect 6: Hacking the Locked Box
// ----------------------------------------------------------------------------
// String questItem = 'Golden Key';
// questItem = 'Silver Key'; // Works!

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional syntax error demonstration (unclosed string)): The Misleading Clue: The Line Above
// ----------------------------------------------------------------------------
// String hero = 'Knight;
// int health = 100;

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: UNDEFINED_IDENTIFIER)): ✍️ Write & Modify: The Detective Challenge
// ----------------------------------------------------------------------------
// void main() {
//   String knightName = Arthur;
//   int goldCoins = '50';
//   String weapon = Sword;
//
//   print(knightname);
//   goldCoins = '100';
//   print(weapon);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): ✍️ Write & Modify: The Detective Challenge
// ----------------------------------------------------------------------------
// String knightName = Arthur;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): ✍️ Write & Modify: The Detective Challenge
// ----------------------------------------------------------------------------
// int goldCoins = '50';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): ✍️ Write & Modify: The Detective Challenge
// ----------------------------------------------------------------------------
// String weapon = Sword;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): ✍️ Write & Modify: The Detective Challenge
// ----------------------------------------------------------------------------
// print(knightname);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): ✍️ Write & Modify: The Detective Challenge
// ----------------------------------------------------------------------------
// goldCoins = '100';

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Detective Challenge
// ----------------------------------------------------------------------------
void example2_writeModifyTheDetective() {
  String knightName = 'Arthur';
  int goldCoins = 50;
  String weapon = 'Sword';

  print(knightName);
  goldCoins = 100;
  print(weapon);
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 9: The Code Detective: Finding and Fixing Common Dart Errors');
  print('============================================================');

  print('\n--- Example 1: Suspect 4: Time Travel (Using a Variable Before Declaring It) ---');
  example1_suspect4TimeTravel();

  print('\n--- Example 2: ✍️ Write & Modify: The Detective Challenge ---');
  example2_writeModifyTheDetective();
}
