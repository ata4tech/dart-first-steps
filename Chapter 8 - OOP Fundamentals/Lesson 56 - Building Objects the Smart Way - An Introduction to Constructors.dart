// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 8 — OOP Fundamentals
// Lesson:  Lesson 56: Building Objects the Smart Way: An Introduction to Constructors
// Run:     dart run "Chapter 8 - OOP Fundamentals/Lesson 56 - Building Objects the Smart Way - An Introduction to Constructors.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: The Trap: The Empty Box
// ----------------------------------------------------------------------------
class Robot {
  String? name;
  int? armor;
}

void example1_theTrapTheEmpty() {
  // 1. Create an empty robot
  Robot myRobot = Robot();

  // 2. Assign values to its properties separately
  myRobot.name = 'Aegis';
  myRobot.armor = 100;
}

// ----------------------------------------------------------------------------
// Example 2: Example
// ----------------------------------------------------------------------------
class RobotEx2 {
  // These properties must receive values when a robot is created
  String name;
  int armor;

  // The constructor
  RobotEx2(this.name, this.armor);
}

void example2_example() {
  // Create a complete robot in one step
  RobotEx2 myRobot = RobotEx2('Aegis', 100);
  print('${myRobot.name} is online with ${myRobot.armor} armor!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Example
// ----------------------------------------------------------------------------
// Robot(this.name, this.armor);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Example
// ----------------------------------------------------------------------------
// Robot myRobot = Robot('Aegis', 100);

// ----------------------------------------------------------------------------
// Example 3: 🧠 Predict: The Mix-Up Trap
// ----------------------------------------------------------------------------
class Alien {
  int eyes;
  int tentacles;
  int teeth;
  Alien(this.eyes, this.tentacles, this.teeth);
}

void example3_predictTheMixUp() {
  // We want 2 eyes, 8 tentacles, and 50 teeth
  Alien boss = Alien(2, 50, 8);
}

// ----------------------------------------------------------------------------
// Example 4: The Label Maker: Named Parameters
// ----------------------------------------------------------------------------
class AlienEx4 {
  String species;
  int eyes;

  // Constructor with named parameters
  AlienEx4({
    required this.species,
    required this.eyes,
  });
}

void example4_theLabelMakerNamed() {
  // Provide each value using its property name
  AlienEx4 boss = AlienEx4(
    eyes: 8,
    species: 'Zorgon',
  );
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Locking the Vault: `final`
// ----------------------------------------------------------------------------
// boss.eyes = 2;

// ----------------------------------------------------------------------------
// Example 5: Locking the Vault: `final`
// ----------------------------------------------------------------------------
class Vault {
  // These properties cannot be reassigned
  final int password;
  final double goldAmount;

  Vault({
    required this.password,
    required this.goldAmount,
  });
}

void example5_lockingTheVaultFinal() {
  Vault safe = Vault(
    password: 1234,
    goldAmount: 5000.0,
  );

  // This would cause an error:
  // safe.goldAmount = 0.0;
}

// ----------------------------------------------------------------------------
// Example 6: The Factory Presets: Named Constructors
// ----------------------------------------------------------------------------
class User {
  final String username;
  final bool isAdmin;

  // The regular constructor
  User({
    required this.username,
    required this.isAdmin,
  });

  // A named constructor for creating administrators
  User.admin(String name)
      : username = name,
        isAdmin = true;
}

void example6_theFactoryPresetsNamed() {
  // Create a normal user
  User normalPlayer = User(
    username: 'Alex',
    isAdmin: false,
  );

  // Create an administrator using the preset
  User bossPlayer = User.admin('Commander');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Factory Presets: Named Constructors
// ----------------------------------------------------------------------------
// User.admin(String name)
//     : username = name,
//       isAdmin = true;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Factory Inspector: Validation
// ----------------------------------------------------------------------------
// User(username: '', isAdmin: false);

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Factory Inspector: Validation
// ----------------------------------------------------------------------------
// class User {
//   final String username;
//
//   User({required this.username}) {
//     // Check the username
//     if (username == '') {
//       throw ArgumentError('Username cannot be blank!');
//     }
//   }
// }

// ----------------------------------------------------------------------------
// Example 7: ✍️ Write & Modify: The Spaceship Factory
// ----------------------------------------------------------------------------
class Spaceship {
  // Properties that cannot be changed after creation
  final String name;
  final int hullIntegrity;

  // Constructor with required named parameters`
  Spaceship({
    required this.name,
    required this.hullIntegrity,
  }) {
    // Check that the ship has positive armor
    if (hullIntegrity <= 0) {
      throw ArgumentError('A ship must have positive hull armor!');
    }
  }

  // A named constructor for creating scout ships
  Spaceship.scout(String shipName)
      : name = shipName,
        hullIntegrity = 50;
}

void example7_writeModifyTheSpaceship() {
  // 1. Build a custom heavy cruiser
  Spaceship cruiser = Spaceship(
    name: 'Titan',
    hullIntegrity: 500,
  );

  print('Built: ${cruiser.name} with ${cruiser.hullIntegrity} armor.');

  // 2. Build a scout ship using the preset
  Spaceship fastScout = Spaceship.scout('Ranger');

  print('Built: ${fastScout.name} with ${fastScout.hullIntegrity} armor.');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
// Spaceship brokenShip = Spaceship(
//   name: 'Debris',
//   hullIntegrity: -10,
// );

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 56: Building Objects the Smart Way: An Introduction to Constructors');
  print('============================================================');

  print('\n--- Example 1: The Trap: The Empty Box ---');
  example1_theTrapTheEmpty();

  print('\n--- Example 2: Example ---');
  example2_example();

  print('\n--- Example 3: 🧠 Predict: The Mix-Up Trap ---');
  example3_predictTheMixUp();

  print('\n--- Example 4: The Label Maker: Named Parameters ---');
  example4_theLabelMakerNamed();

  print('\n--- Example 5: Locking the Vault: `final` ---');
  example5_lockingTheVaultFinal();

  print('\n--- Example 6: The Factory Presets: Named Constructors ---');
  example6_theFactoryPresetsNamed();

  print('\n--- Example 7: ✍️ Write & Modify: The Spaceship Factory ---');
  example7_writeModifyTheSpaceship();
}
