// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 9 — Encapsulation: Protecting Data in Dart
// Lesson:  Lesson 61: Advanced Setters: Validating Data and Managing Object State
// Run:     dart run "Chapter 9- Encapsulation – Protecting Data in Dart/Lesson 61 - Advanced Setters - Validating Data and Managing Object State.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lesson 61: Advanced Setters: Validating Data and Managing Object State
// ----------------------------------------------------------------------------
// user.username = "  ALiCe  ";

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Car Wash Setter
// ----------------------------------------------------------------------------
class UserProfile {
  String _username = "guest";

  String get username => _username;

  // The Cleaning Pipeline!
  set username(String rawInput) {

    // Step 1: Remove unnecessary spaces from the beginning and end
    String cleaned = rawInput.trim();

    // Step 2: Reject the input if it is empty
    if (cleaned.isEmpty) {
      print("❌ Error: Username cannot be blank.");
      return;
    }

    // Step 3: Convert all letters to lowercase
    _username = cleaned.toLowerCase();

    print("✅ Successfully saved username: $_username");
  }
}

void example1_recognizeTheCarWash() {
  UserProfile profile = UserProfile();

  // Send the setter a username with messy formatting
  profile.username = "   ALiCe   ";

  // Check the cleaned username
  print("Final stored name: ${profile.username}");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Out-of-Sync Trap
// ----------------------------------------------------------------------------
// double _celsius = 25.0;
// double _fahrenheit = 77.0;

// ----------------------------------------------------------------------------
// Example 2: The Solution: A Single Source of Truth
// ----------------------------------------------------------------------------
class ThermalSensor {
  // 1. The Single Source of Truth
  double _celsius = 25.0;

  double get celsius => _celsius;

  // 2. The Setter: Check the new temperature
  set celsius(double newTemp) {
    if (newTemp >= -273.15) {
      _celsius = newTemp;
    } else {
      print("❌ Error: Temperature cannot fall below absolute zero.");
    }
  }

  // 3. The Computed Getter: Calculate Fahrenheit when needed
  double get fahrenheit => (_celsius * 9 / 5) + 32;
}

void example2_theSolutionASingle() {
  ThermalSensor sensor = ThermalSensor();

  // Change the Celsius temperature
  sensor.celsius = 0.0;

  // Fahrenheit is calculated automatically
  print("Temp: ${sensor.celsius}°C | ${sensor.fahrenheit}°F");
}

// ----------------------------------------------------------------------------
// Example 3: 👀 Recognize: The Security Log
// ----------------------------------------------------------------------------
class SystemConfig {
  int _maxPlayers = 100;

  int get maxPlayers => _maxPlayers;

  set maxPlayers(int newLimit) {
    if (newLimit <= 0) {
      print("🚨 AUDIT WARNING: Player limit must be greater than zero.");
      return;
    }

    // Record the change before updating the value
    print("📝 SYSTEM LOG: maxPlayers changing from $_maxPlayers to $newLimit");

    _maxPlayers = newLimit;
  }
}

void example3_recognizeTheSecurityLog() {
  SystemConfig config = SystemConfig();

  // The setter checks and records the change
  config.maxPlayers = 250;
}

// ----------------------------------------------------------------------------
// Example 4: ✍️ Write & Modify: The Smart Climate Hub
// ----------------------------------------------------------------------------
class ClimateControl {
  double _targetTemp = 22.0;
  String _systemStatus = "IDLE";

  double get targetTemp => _targetTemp;
  String get systemStatus => _systemStatus;

  set targetTemp(double newTemp) {
    // 1. Validate the new temperature
    if (newTemp < 16.0 || newTemp > 32.0) {
      print("❌ Error: Target must be between 16°C and 32°C.");
      return;
    }

    // 2. Save the new temperature
    _targetTemp = newTemp;
    print("🌡️ Target temperature set to $_targetTemp°C.");

    // 3. Update the system status automatically
    if (_targetTemp > 26.0) {
      _systemStatus = "COOLING ❄️";
    } else if (_targetTemp < 20.0) {
      _systemStatus = "HEATING 🔥";
    } else {
      _systemStatus = "IDLE 💤";
    }
  }
}

void example4_writeModifyTheSmart() {
  ClimateControl hub = ClimateControl();

  // Test 1: Lower the temperature
  hub.targetTemp = 18.0;
  print("Status is now: ${hub.systemStatus}\n");

  // Test 2: Raise the temperature
  hub.targetTemp = 30.0;
  print("Status is now: ${hub.systemStatus}\n");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Add an Audit Log
// ----------------------------------------------------------------------------
// _targetTemp = newTemp;

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 61: Advanced Setters: Validating Data and Managing Object State');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Car Wash Setter ---');
  example1_recognizeTheCarWash();

  print('\n--- Example 2: The Solution: A Single Source of Truth ---');
  example2_theSolutionASingle();

  print('\n--- Example 3: 👀 Recognize: The Security Log ---');
  example3_recognizeTheSecurityLog();

  print('\n--- Example 4: ✍️ Write & Modify: The Smart Climate Hub ---');
  example4_writeModifyTheSmart();
}
