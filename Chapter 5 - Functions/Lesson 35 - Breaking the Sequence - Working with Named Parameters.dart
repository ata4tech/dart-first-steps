// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 5 — Functions
// Lesson:  Lesson 35: Breaking the Sequence: Working with Named Parameters
// Run:     dart run "Chapter 5 - Functions/Lesson 35 - Breaking the Sequence - Working with Named Parameters.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Superseded by updated version below): 👀 Defining Named Parameters
// ----------------------------------------------------------------------------
// // 1. Named parameters are placed inside curly braces { }
// void createAvatar({
//   required String playerName,
//   String hairColor = "Black",
//   String outfit = "Basic T-Shirt"
// }) {
//   print("Avatar Created for: $playerName");
//   print("- Hair: $hairColor");
//   print("- Outfit: $outfit\n");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: UNDEFINED_NAMED_PARAMETER)): 👀 Defining Named Parameters
// ----------------------------------------------------------------------------
// void main() {
//   print("--- Player 1 ---");
//   // Only the required parameter is provided
//   createAvatar(playerName: "Alex");
//   print("--- Player 2 ---");
//   // We skip hairColor and provide an outfit
//   createAvatar(playerName: "Sam", outfit: "Space Suit");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: UNDEFINED_NAMED_PARAMETER)): The Order of Arguments Does Not Matter
// ----------------------------------------------------------------------------
// void main() {
//   // Outfit first, hair color second, and name last!
//   createAvatar(
//     outfit: "Sports Uniform",
//     hairColor: "Neon Green",
//     playerName: "Zane"
//   );
// }

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Spaceship Upgrader
// ----------------------------------------------------------------------------
void upgradeShip({
  required String shipClass,
  int laserPower = 10,
  bool hasShields = true
}) {
  print("Ship Class: $shipClass");
  print("- Lasers: $laserPower");
  print("- Shields Active: $hasShields");
}

void example1_predictTheSpaceshipUpgrader() {
  upgradeShip(hasShields: false, shipClass: "Scout");
}

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Game Settings Menu
// ----------------------------------------------------------------------------
// 1. Create a function with named parameters
void applySettings({
  required String profileName,
  int volume = 50,
  bool subtitles = false
}) {
  print("Settings saved for Profile: $profileName");
  print("Volume level: $volume");
  print("Subtitles ON: $subtitles\n");
}

void example2_writeModifyTheGame() {
  print("Loading Game Options...\n");

  // Player A: Uses all default settings
  applySettings(profileName: "PlayerOne");

  // Player B: Changes subtitles but keeps the default volume
  applySettings(subtitles: true, profileName: "Jordan");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
//     print("Brightness: $brightness");

// ----------------------------------------------------------------------------
// Reference Snippet (Incorrect syntax demonstration): Mistake 1: Forgetting the Labels
// ----------------------------------------------------------------------------
//     applySettings("Jordan", 100);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Mistake 1: Forgetting the Labels
// ----------------------------------------------------------------------------
//     applySettings(profileName: "Jordan", volume: 100);

// ----------------------------------------------------------------------------
// Shared Declarations: Mistake 2: Forgetting `required` or a Default Value
// ----------------------------------------------------------------------------
void createAvatar({
  required String playerName,
  String hairColor = "Black"
}) {
  print(playerName);
  print(hairColor);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Incorrect syntax demonstration): Mistake 3: Making a Typo in a Parameter Name
// ----------------------------------------------------------------------------
//     createAvatar(playrName: "Alex");

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Mistake 3: Making a Typo in a Parameter Name
// ----------------------------------------------------------------------------
//     createAvatar(playerName: "Alex");

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 35: Breaking the Sequence: Working with Named Parameters');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Spaceship Upgrader ---');
  example1_predictTheSpaceshipUpgrader();

  print('\n--- Example 2: ✍️ Write & Modify: The Game Settings Menu ---');
  example2_writeModifyTheGame();
}
