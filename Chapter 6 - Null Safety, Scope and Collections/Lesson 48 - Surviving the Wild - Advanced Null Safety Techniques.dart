// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 48: Surviving the Wild: Advanced Null Safety Techniques
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 48 - Surviving the Wild - Advanced Null Safety Techniques.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Agent Database
// ----------------------------------------------------------------------------
void example1_recognizeTheAgentDatabase() {
  // A List containing Maps with different value types
  List<Map<String, dynamic>> agentFiles = [
    {'name': 'Agent Nova', 'codename': 'Eagle', 'missions': 42},
    {'name': 'Agent Rex', 'codename': null, 'missions': 15},
    {'name': null, 'codename': 'Shadow', 'missions': null},
  ];

  print('=== SECRET AGENT ROSTER ===\n');

  for (int i = 0; i < agentFiles.length; i++) {
    // Get one agent's Map from the List
    Map<String, dynamic> agent = agentFiles[i];

    // Use backup values when information is missing
    String name = agent['name'] ?? 'UNKNOWN IDENTITY';
    String codename = agent['codename'] ?? 'CLASSIFIED';
    int missions = agent['missions'] ?? 0;

    print(
      'Agent ${i + 1}: $name | '
      'Codename: $codename | Missions: $missions',
    );
  }
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Spaceship Fleet
// ----------------------------------------------------------------------------
void example2_predictTheSpaceshipFleet() {
  List<Map<String, dynamic>> fleet = [
    {'ship': 'Star-Cruiser', 'shields': '100%'},
    {'ship': 'Scout', 'shields': null},
    {'ship': 'Destroyer', 'shields': '80%'},
  ];

  // Keep only ships whose shield information is not null
  var readyShips = fleet.where((ship) => ship['shields'] != null);
  print('Total ships in fleet: ${fleet.length}');
  print('Ships ready for battle: ${readyShips.length}');
}

// ----------------------------------------------------------------------------
// Example 3: 3. The Decimal Scissors (`.toStringAsFixed()`)
// ----------------------------------------------------------------------------
void example3_part3thedecimalscissors() {
  int totalShips = 3;
  int readyShips = 2;

  // 1. Calculate the percentage
  double rawPercentage = (readyShips / totalShips) * 100;

  // 2. Keep exactly one decimal place
  String beautifulPercent = rawPercentage.toStringAsFixed(1);
  print('Fleet Readiness: $beautifulPercent%');
}

// ----------------------------------------------------------------------------
// Example 4: The `is` Keyword
// ----------------------------------------------------------------------------
void example4_theIsKeyword() {
  // The incoming data is not what we expected!
  dynamic alienTransmission = 'CONNECTION ERROR: DATA LOST';

  print('Receiving transmission...');

  // Check whether the received value is a Map
  if (alienTransmission is Map<String, dynamic>) {

    // This block runs only if the value is a matching Map
    String message = alienTransmission['message'] ?? 'No message';
    print('Alien says: $message');

  } else {
    // Handle the unexpected data safely
    print('Security Alert: The transmission was corrupted. Package rejected.');
  }
}

// ----------------------------------------------------------------------------
// Example 5: ✍️ Write & Modify: The Safety Net Tower
// ----------------------------------------------------------------------------
void example5_writeModifyTheSafety() {
  // The ship's power sources. Some are unavailable!
  String? solarPanels = null;
  String? backupBattery = null;
  String? emergencyGenerator = 'Diesel Engine';

  print('Starting spaceship engines...');

  // Try each power source until we find one that is available
  String activePower = solarPanels ??
      backupBattery ??
      emergencyGenerator ??
      'Total Blackout!';

  print('Engines are running on: $activePower');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It.
// ----------------------------------------------------------------------------
// String? backupBattery = null;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It.
// ----------------------------------------------------------------------------
// String? backupBattery = 'Lithium Cell';

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 48: Surviving the Wild: Advanced Null Safety Techniques');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Agent Database ---');
  example1_recognizeTheAgentDatabase();

  print('\n--- Example 2: 🧠 Predict: The Spaceship Fleet ---');
  example2_predictTheSpaceshipFleet();

  print('\n--- Example 3: 3. The Decimal Scissors (`.toStringAsFixed()`) ---');
  example3_part3thedecimalscissors();

  print('\n--- Example 4: The `is` Keyword ---');
  example4_theIsKeyword();

  print('\n--- Example 5: ✍️ Write & Modify: The Safety Net Tower ---');
  example5_writeModifyTheSafety();
}
