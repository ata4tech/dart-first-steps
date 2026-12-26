// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 8 — OOP Fundamentals
// Lesson:  Lesson 58: Guarding Your Objects: Data Protection and Method Chaining
// Run:     dart run "Chapter 8 - OOP Fundamentals/Lesson 58 - Guarding Your Objects - Data Protection and Method Chaining.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 👀 Recognize: Guarding the Race Car
// ----------------------------------------------------------------------------
// class RaceCar {
//   double speed;
//
//   // The Bouncer: Sets the starting speed
//   RaceCar({this.speed = 0.0});
//
//   // The Secure Vault: Controls how the speed changes
//   void brake(double brakePower) {
//     // 1. Ignore invalid braking values
//     if (brakePower <= 0) {
//       return;
//     }
//
//     // 2. Reduce the current speed
//     speed -= brakePower;
//
//     // 3. Make sure the speed never drops below zero
//     if (speed < 0) {
//       speed = 0.0;
//     }
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Modern Shortcut: `clamp()`
// ----------------------------------------------------------------------------
// void brake(double brakePower) {
//   if (brakePower <= 0) return;
//   speed = (speed - brakePower).clamp(0.0, double.infinity);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Modern Shortcut: `clamp()`
// ----------------------------------------------------------------------------
// .clamp(0.0, double.infinity)

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Method Chaining: The Car Wash Analogy
// ----------------------------------------------------------------------------
// myCar.soap().rinse().dry();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Secret: `return this;`
// ----------------------------------------------------------------------------
// return this;

// ----------------------------------------------------------------------------
// Example 1: The Secret: `return this;`
// ----------------------------------------------------------------------------
class RobotAssembler {
  String robotName = 'Blank Unit';
  String color = 'Unpainted';
  String weapon = 'None';

  // 1. Paint the robot and return the current object
  RobotAssembler paint(String newColor) {
    color = newColor;
    return this;
  }

  // 2. Equip the robot and return the current object
  RobotAssembler equip(String newWeapon) {
    weapon = newWeapon;
    return this;
  }

  // 3. Deploy the robot
  void deploy(String name) {
    robotName = name;
    print(
      'Deployed $robotName: A $color robot armed with $weapon!',
    );
  }
}

void example1_theSecretReturnThis() {
  RobotAssembler factory = RobotAssembler();

  // Chain several actions together
  factory
      .paint('Crimson Red')
      .equip('Plasma Cannons')
      .deploy('Ares');
}

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Hero's Journey
// ----------------------------------------------------------------------------
class GamePlayer {
  // 1. The Bouncer: The name is set when the player is created
  final String name;

  // The score starts at zero
  int score = 0;

  GamePlayer({required this.name});

  // 2. The Secure Vault: Controls how points are added
  void gainPoints(int points) {
    if (points > 0) {
      score += points;
      print('$name gained $points XP! Total: $score');
    } else if (points < 0) {
      print('❌ Hack Attempt: Cannot award negative points!');
    }
    // Zero points are simply ignored
  }
}

void example2_writeModifyTheHero() {
  GamePlayer hero = GamePlayer(name: 'Alex');
  print('--- Adventure Starts ---');
  hero.gainPoints(10);  // Alex finds a coin!
  hero.gainPoints(25);  // Alex defeats a monster!

  // A glitch tries to steal points!
  hero.gainPoints(-50);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Add Method Chaining
// ----------------------------------------------------------------------------
// void gainPoints(int points)

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Add Method Chaining
// ----------------------------------------------------------------------------
// GamePlayer gainPoints(int points)

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Add Method Chaining
// ----------------------------------------------------------------------------
// GamePlayer gainPoints(int points) {
//   if (points > 0) {
//     score += points;
//     print('$name gained $points XP! Total: $score');
//   } else if (points < 0) {
//     print('❌ Hack Attempt: Cannot award negative points!');
//   }
//   return this;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Add Method Chaining
// ----------------------------------------------------------------------------
// hero.gainPoints(10).gainPoints(25).gainPoints(-50);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 58: Guarding Your Objects: Data Protection and Method Chaining');
  print('============================================================');

  print('\n--- Example 1: The Secret: `return this;` ---');
  example1_theSecretReturnThis();

  print('\n--- Example 2: ✍️ Write & Modify: The Hero\'s Journey ---');
  example2_writeModifyTheHero();
}
