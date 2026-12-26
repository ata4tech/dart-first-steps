// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 7 — Exceptions
// Lesson:  Lesson 52: The Ultimate Cleanup Crew: Understanding the `finally` Block
// Run:     dart run "Chapter 7 - Exceptions/Lesson 52 - The Ultimate Cleanup Crew - Understanding the finally Block.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Forgotten Valve
// ----------------------------------------------------------------------------
void example1_recognizeTheForgottenValve() {
  print('Turning on the water...');
  bool waterIsRunning = true;

  try {
    print('Washing the apple...');

    // A spider appears!
    throw Exception('Giant Spider!');

    // These instructions are skipped!
    waterIsRunning = false;
    print('Turning off the water.');

  } catch (e) {
    print('Ahhh! Running away from: $e');
  }
  print('Water is currently running: $waterIsRunning');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The Forgotten Valve
// ----------------------------------------------------------------------------
// waterIsRunning = false;
// print('Turning off the water.');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Solution: The `finally` Block
// ----------------------------------------------------------------------------
// try {
//   // 1. Try: Run instructions that might cause an error.
//
// } on FormatException {
//   // 2. Specific Catch: Handle a particular type of error.
//
// } catch (e) {
//   // 3. General Catch: Handle other errors.
//
// } finally {
//   // 4. Finally: Run cleanup instructions.
// }

// ----------------------------------------------------------------------------
// Example 2: The Solution: The `finally` Block
// ----------------------------------------------------------------------------
void example2_theSolutionTheFinally() {
  print('Turning on the water...');
  bool waterIsRunning = true;

  try {
    print('Washing the apple...');
    throw Exception('Giant Spider!');

  } catch (e) {
    print('Ahhh! Caught an error: $e');

  } finally {
    // The cleanup crew arrives!
    print('Carefully reaching back to turn off the sink...');
    waterIsRunning = false;
  }
  print('Is the water running? $waterIsRunning');
}

// ----------------------------------------------------------------------------
// Example 3: The "Early Return" Proof
// ----------------------------------------------------------------------------
void checkVault() {
  try {
    print('Opening Vault...');
    return; // Leave the function immediately!

  } finally {
    print('Closing Vault...');
  }
}

void example3_theEarlyReturnProof() {
  checkVault();
}

// ----------------------------------------------------------------------------
// Example 4: ✍️ Write & Modify: The Spaceship Airlock
// ----------------------------------------------------------------------------
void retrieveTool(String toolName) {
  bool airlockIsOpen = false;

  print('\n--- Mission Start ---');

  try {
    print('Opening outer airlock...');
    airlockIsOpen = true;

    if (toolName == 'Alien Artifact') {
      // A space-bug attacks!
      throw Exception('Hostile organism detected on the artifact!');
    }
    print('Successfully retrieved the $toolName.');

  } catch (e) {
    // The astronaut returns to safety!
    print('🚨 EMERGENCY: $e');
    print('Aborting mission and running inside!');

  } finally {
    // The cleanup crew seals the airlock!
    if (airlockIsOpen) {
      print('⚙️ Auto-System: Sealing outer airlock doors...');
      airlockIsOpen = false;
      print('⚙️ Auto-System: Airlock secured.');
    }
  }
  print('Mission Log Complete. Oxygen levels safe.');
}

void example4_writeModifyTheSpaceship() {
  // Mission 1: A peaceful tool retrieval
  retrieveTool('Wrench');

  // Mission 2: A dangerous discovery!
  retrieveTool('Alien Artifact');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
// if (toolName == '') {
//   throw ArgumentError('No tool selected!');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
// retrieveTool('');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify the Code
// ----------------------------------------------------------------------------
// if (airlockIsOpen)

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 52: The Ultimate Cleanup Crew: Understanding the `finally` Block');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Forgotten Valve ---');
  example1_recognizeTheForgottenValve();

  print('\n--- Example 2: The Solution: The `finally` Block ---');
  example2_theSolutionTheFinally();

  print('\n--- Example 3: The "Early Return" Proof ---');
  example3_theEarlyReturnProof();

  print('\n--- Example 4: ✍️ Write & Modify: The Spaceship Airlock ---');
  example4_writeModifyTheSpaceship();
}
