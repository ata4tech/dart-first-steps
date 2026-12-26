// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 9 — Encapsulation: Protecting Data in Dart
// Lesson:  Lesson 62: The Bulletproof Glass Window: Understanding Getters
// Run:     dart run "Chapter 9- Encapsulation – Protecting Data in Dart/Lesson 62 - The Bulletproof Glass Window - Understanding Getters.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The `get` Keyword
// ----------------------------------------------------------------------------
class Ninja {
  // 1. The Vault: Private data
  String _secretIdentity = 'Hanzo';

  // 2. The Window: A Getter for reading the private data
  String get identity => _secretIdentity;
}

void example1_recognizeTheGetKeyword() {
  Ninja shadow = Ninja();

  // We can read the name through the Getter
  print("The ninja's name is ${shadow.identity}.");

  // We cannot change the name through this Getter:
  // shadow.identity = 'Bob';
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The `get` Keyword
// ----------------------------------------------------------------------------
// String get identity => _secretIdentity;

// ----------------------------------------------------------------------------
// Reference Snippet (Code fragment / illustrative snippet): Why Not Just Use a Method?
// ----------------------------------------------------------------------------
// // A normal method that returns the private name
// String getIdentity() {
//   return _secretIdentity;
// }
//
// // Calling the method
// print(shadow.getIdentity());

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Not Just Use a Method?
// ----------------------------------------------------------------------------
// shadow.jump();
// shadow.attack();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Not Just Use a Method?
// ----------------------------------------------------------------------------
// print(shadow.identity);

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Live Translator (Computed Getters)
// ----------------------------------------------------------------------------
class Dragon {
  // The original data
  int _goldCoins = 50;

  // The Setter: Controls changes to the gold
  set goldCoins(int amount) {
    if (amount >= 0) {
      _goldCoins = amount;
    }
  }

  // The Computed Getter: Calculates the threat level
  String get threatLevel => 'Level ${_goldCoins ~/ 10} Boss';
}

void example2_predictTheLiveTranslator() {
  Dragon smaug = Dragon();

  // Add more gold to the dragon's vault
  smaug.goldCoins = 200;
  print(smaug.threatLevel);
}

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write &amp; Modify: The Arcade Machine
// ----------------------------------------------------------------------------
class ArcadeMachine {
  // 1. The Vault: Private data
  int _tokens = 0;

  // 2. The Window: Read-only access to the token count
  int get tokens => _tokens;

  // 3. The Computed Getter: Checks whether the player can start
  bool get isReadyToPlay => _tokens >= 3;

  // 4. The Drop-Box: Controls how tokens are added
  set insertTokens(int amount) {
    if (amount > 0) {
      _tokens += amount;
      print('Inserted $amount tokens. Total: $_tokens');
    } else {
      print('Invalid number of tokens!');
    }
  }

  // 5. The Action: Starts the game
  void pressStart() {
    if (isReadyToPlay) {
      _tokens -= 3;
      print('Game Started! Tokens remaining: $_tokens');
    } else {
      print('Insert more tokens! You have $_tokens/3.');
    }
  }
}

void example3_writeAmpModifyThe() {
  print('=== Retro Arcade ===');
  ArcadeMachine pacman = ArcadeMachine();

  // Read the current token count
  print('Current tokens: ${pacman.tokens}');

  // Add tokens through the Setter
  pacman.insertTokens = 2;

  // Try to start the game
  pacman.pressStart(); // Not enough tokens!

  // Add more tokens
  pacman.insertTokens = 5;

  // Start the game
  pacman.pressStart(); // Game starts successfully!
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Try to Modify It
// ----------------------------------------------------------------------------
// pacman._tokens = 100;

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 62: The Bulletproof Glass Window: Understanding Getters');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The `get` Keyword ---');
  example1_recognizeTheGetKeyword();

  print('\n--- Example 2: 🧠 Predict: The Live Translator (Computed Getters) ---');
  example2_predictTheLiveTranslator();

  print('\n--- Example 3: ✍️ Write &amp; Modify: The Arcade Machine ---');
  example3_writeAmpModifyThe();
}
