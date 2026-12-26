// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 8 — OOP Fundamentals
// Lesson:  Lesson 54: Upgrading Methods: Working with Parameters and Return Values
// Run:     dart run "Chapter 8 - OOP Fundamentals/Lesson 54 - Upgrading Methods - Working with Parameters and Return Values.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Backup Plan Reminder (`??`)
// ----------------------------------------------------------------------------
// String? name;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Backup Plan Reminder (`??`)
// ----------------------------------------------------------------------------
// name ?? "Unknown"

// ----------------------------------------------------------------------------
// Shared Declarations: Part 1: Parameters (The Input Slot)
// ----------------------------------------------------------------------------
class Robot {
  String? name;

  // The String target is the method's input parameter
  void blastLaser(String target) {
    String robotName = name ?? "Unit-99";
    print("$robotName fires a laser at the $target!");
  }
}

// ----------------------------------------------------------------------------
// Example 1: Part 1: Parameters (The Input Slot)
// ----------------------------------------------------------------------------
void example1_part1ParametersThe() {
  Robot defender = Robot();
  defender.name = "Aegis";

  // Pass "Asteroid" into the method
  defender.blastLaser("Asteroid");

  // Pass a different target
  defender.blastLaser("Alien Ship");
}

// ----------------------------------------------------------------------------
// Example 2: Multiple Inputs
// ----------------------------------------------------------------------------
class RobotEx2 {
  String? name;

  // This method needs two input parameters
  void paintWall(String color, int coatsOfPaint) {
    print(
      "${name ?? 'Robot'} is painting the wall $color with $coatsOfPaint coats."
    );
  }
}

void example2_multipleInputs() {
  RobotEx2 painter = RobotEx2();

  // Provide both values in the correct order
  painter.paintWall("Blue", 2);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Multiple Inputs
// ----------------------------------------------------------------------------
// painter.paintWall("Blue", 2);

// ----------------------------------------------------------------------------
// Shared Declarations: Returning a Number
// ----------------------------------------------------------------------------
class Spaceship {
  int? weight;

  // This method returns an int
  int calculateFuel(int distance) {
    int shipWeight = weight ?? 1000;

    // Calculate the required fuel
    int fuelNeeded = shipWeight * distance;

    // Send the result back
    return fuelNeeded;
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Returning a Number
// ----------------------------------------------------------------------------
// int calculateFuel(int distance)

// ----------------------------------------------------------------------------
// Example 3: Returning a Number
// ----------------------------------------------------------------------------
void example3_returningANumber() {
  Spaceship apollo = Spaceship();
  apollo.weight = 500;

  // Call the method and store its returned value
  int totalFuel = apollo.calculateFuel(10);

  print("We need $totalFuel gallons of fuel for the trip.");
}

// ----------------------------------------------------------------------------
// Example 4: Returning a Boolean (True/False)
// ----------------------------------------------------------------------------
class Player {
  int? experiencePoints;

  // This method returns true or false
  bool isReadyForLevelUp() {
    int currentXp = experiencePoints ?? 0;

    // Return true if XP is at least 1000
    return currentXp >= 1000;
  }
}

void example4_returningABooleanTrue() {
  Player hero = Player();
  hero.experiencePoints = 1200;

  if (hero.isReadyForLevelUp()) {
    print("Congratulations! You leveled up!");
  }
}

// ----------------------------------------------------------------------------
// Example 5: 👀 Recognize: The Math Engine
// ----------------------------------------------------------------------------
class Calculator {
  double add(double a, double b) {
    return a + b;
  }

  double multiply(double a, double b) {
    return a * b;
  }

  double divide(double a, double b) {
    return a / b;
  }
}

void example5_recognizeTheMathEngine() {
  Calculator calc = Calculator();

  print("10 + 5 = ${calc.add(10, 5)}");
  print("4 * 6 = ${calc.multiply(4, 6)}");
}

// ----------------------------------------------------------------------------
// Shared Declarations: 👀 Recognize: The Math Engine
// ----------------------------------------------------------------------------
double add(double a, double b) {
  return a + b;
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Impossible Math
// ----------------------------------------------------------------------------
// calc.divide(10, 0);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Impossible Math
// ----------------------------------------------------------------------------
// print(calc.divide(10, 0));

// ----------------------------------------------------------------------------
// Example 6: ✍️ Write & Modify: The Mars Habitat Thermostat
// ----------------------------------------------------------------------------
class Temperature {
  // The temperature starts without a value
  double? celsius;

  // Receive a new temperature and store it
  void setCelsius(double newCelsius) {
    celsius = newCelsius;
  }

  // Calculate and return the temperature in Fahrenheit
  double toFahrenheit() {
    double safeCelsius = celsius ?? 0.0;
    return (safeCelsius * 9 / 5) + 32;
  }
}

void example6_writeModifyTheMars() {
  // 1. Create the object
  Temperature marsHabitat = Temperature();

  // 2. Send a temperature into the object
  marsHabitat.setCelsius(25.0);

  // 3. Get the converted temperature back
  double fahrenheit = marsHabitat.toFahrenheit();

  print("Habitat Temp: ${marsHabitat.celsius}°C");
  print("Habitat Temp: $fahrenheit°F");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): ✍️ Write & Modify: The Mars Habitat Thermostat
// ----------------------------------------------------------------------------
// double safeCelsius = celsius ?? 0.0;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 1: Run the Code
// ----------------------------------------------------------------------------
// Habitat Temp: 25.0°C
// Habitat Temp: 77.0°F

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 54: Upgrading Methods: Working with Parameters and Return Values');
  print('============================================================');

  print('\n--- Example 1: Part 1: Parameters (The Input Slot) ---');
  example1_part1ParametersThe();

  print('\n--- Example 2: Multiple Inputs ---');
  example2_multipleInputs();

  print('\n--- Example 3: Returning a Number ---');
  example3_returningANumber();

  print('\n--- Example 4: Returning a Boolean (True/False) ---');
  example4_returningABooleanTrue();

  print('\n--- Example 5: 👀 Recognize: The Math Engine ---');
  example5_recognizeTheMathEngine();

  print('\n--- Example 6: ✍️ Write & Modify: The Mars Habitat Thermostat ---');
  example6_writeModifyTheMars();
}
