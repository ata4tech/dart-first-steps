// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 11 — Polymorphism: The Power of Flexibility
// Lesson:  Lesson 70: Specialized Builders: Understanding Named Constructors
// Run:     dart run "Chapter 11 - Polymorphism – The Power of Flexibility/Lesson 70 - Specialized Builders - Understanding Named Constructors.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): The Problem: Two Machines with the Same Name
// ----------------------------------------------------------------------------
// class Spaceship {
//   String pilot;
//   String color;
//
//   // Machine 1: Builds a custom spaceship
//   Spaceship(this.pilot, this.color);
//
//   // Machine 2: Builds a gray spaceship
//   // Error! Both constructors have the same name.
//   Spaceship(this.pilot) {
//     color = 'Gray';
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Problem: Two Machines with the Same Name
// ----------------------------------------------------------------------------
// Spaceship('Alex');

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Named Constructor
// ----------------------------------------------------------------------------
class Spaceship {
  String pilot;
  String color;
  bool isVisible;

  // 1. The Main Constructor
  Spaceship(this.pilot, this.color, this.isVisible);

  // 2. Named Constructor: Builds a Defender ship
  Spaceship.defender(this.pilot)
      : color = 'Gray',
        isVisible = true;

  // 3. Named Constructor: Builds a Stealth ship
  Spaceship.stealth(this.pilot)
      : color = 'Black',
        isVisible = false;
}

void example1_recognizeTheNamedConstructor() {
  // Build two specialized spaceships
  Spaceship ship1 = Spaceship.defender('Alex');
  Spaceship ship2 = Spaceship.stealth('Sam');

  print('${ship1.pilot} flies a ${ship1.color} ship.');
  // Output: Alex flies a Gray ship.

  print('${ship2.pilot} is visible: ${ship2.isVisible}');
  // Output: Sam is visible: false
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Pre-Flight Checklist (The Initializer List `:`)
// ----------------------------------------------------------------------------
// Spaceship.defender(this.pilot)
//     : color = 'Gray',
//       isVisible = true;

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Redirecting Constructor
// ----------------------------------------------------------------------------
class Product {
  String name;
  double price;
  int stock;

  // 1. The Main Constructor
  Product(this.name, this.price, this.stock);

  // 2. A Redirecting Named Constructor
  Product.notebook(String productName)
      : this(productName, 5.0, 100);
}

void example2_predictTheRedirectingConstructor() {
  Product item = Product.notebook('Notebook');
  print(item.price);
  print(item.stock);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Real-World Example: The Data Translator (`fromJson`)
// ----------------------------------------------------------------------------
// {
//   'username': 'Hero99',
//   'level': 5
// }

// ----------------------------------------------------------------------------
// Example 3: Real-World Example: The Data Translator (`fromJson`)
// ----------------------------------------------------------------------------
class PlayerProfile {
  final String username;
  final int level;

  // 1. Main Constructor
  const PlayerProfile(this.username, this.level);

  // 2. Named Constructor: Converts a Map into a PlayerProfile
  PlayerProfile.fromJson(Map<String, dynamic> internetData)
      : username = internetData['username'],
        level = internetData['level'];

  void showProfile() {
    print('Player: $username | Level: $level');
  }
}

void example3_realWorldExampleThe() {
    // Imagine this data has arrived from an online server
    Map<String, dynamic> rawData = {
  	'username': 'Player42',
      'level': 42
    };

    // Use the translator constructor to create a PlayerProfile
    PlayerProfile onlinePlayer = PlayerProfile.fromJson(rawData);
    onlinePlayer.showProfile();
    // Output: Player: Player42 | Level: 42
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Difficulty Settings
// ----------------------------------------------------------------------------
// class GameSettings {
//   final int laps;
//   final String difficulty;
//   final bool damageEnabled;
//
//   // TODO 1: Create the Main Constructor
//   // Use the shortcut style to initialize all three properties.
//
//   // TODO 2: Create the Easy Mode Named Constructor
//   // It should take NO parameters.
//   // Use an Initializer List to set:
//   // laps = 3
//   // difficulty = 'Easy'
//   // damageEnabled = false
//
//   // TODO 3: Create the Hardcore Mode Redirecting Constructor
//   // It should accept an int parameter named customLaps.
//   // Use : this() to redirect to the Main Constructor.
//   // Set difficulty to 'Hardcore' and damageEnabled to true.
//
//   void printSettings() {
//     print('Laps: $laps | AI: $difficulty | Damage: $damageEnabled');
//   }
// }
//
// void main() {
//   print('=== MATCH SETTINGS ===');
//
//   // Test the constructors
//   GameSettings customMatch = GameSettings(5, 'Medium', true);
//
//   // TODO 4: Create easyMatch using the .easy() constructor
//
//   // TODO 5: Create proMatch using the .hardcore() constructor
//   // Set the number of laps to 10
//
//   customMatch.printSettings();
//   // easyMatch.printSettings();
//   // proMatch.printSettings();
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// GameSettings(this.laps, this.difficulty, this.damageEnabled);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// GameSettings.easy()
//     : laps = 3,
//       difficulty = 'Easy',
//       damageEnabled = false;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// GameSettings.hardcore(int customLaps)
//     : this(customLaps, 'Hardcore', true);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// GameSettings easyMatch = GameSettings.easy();
// GameSettings proMatch = GameSettings.hardcore(10);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 70: Specialized Builders: Understanding Named Constructors');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Named Constructor ---');
  example1_recognizeTheNamedConstructor();

  print('\n--- Example 2: 🧠 Predict: The Redirecting Constructor ---');
  example2_predictTheRedirectingConstructor();

  print('\n--- Example 3: Real-World Example: The Data Translator (`fromJson`) ---');
  example3_realWorldExampleThe();
}
