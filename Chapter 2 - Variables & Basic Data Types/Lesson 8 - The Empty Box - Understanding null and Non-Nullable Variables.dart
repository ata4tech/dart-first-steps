// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 8: The Empty Box: Understanding `null` and Non-Nullable Variables
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 8 - The Empty Box - Understanding null and Non-Nullable Variables.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lesson 8: The Empty Box: Understanding `null` and Non-Nullable Variables
// ----------------------------------------------------------------------------
// String? spaceshipName = null;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lesson 8: The Empty Box: Understanding `null` and Non-Nullable Variables
// ----------------------------------------------------------------------------
// spaceshipName = 'Falcon';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): What Does `null` Mean?
// ----------------------------------------------------------------------------
// String? spaceshipName = null;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): What Does `null` Mean?
// ----------------------------------------------------------------------------
// spaceshipName = 'Galaxy Cruiser';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): What Does `null` Mean?
// ----------------------------------------------------------------------------
// spaceshipName = null;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): `null` Is NOT the Same as Empty Text
// ----------------------------------------------------------------------------
// String playerOne = '';
// String? playerTwo = null;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Invisible Rule: Non-Nullable Variables
// ----------------------------------------------------------------------------
// String name = 'Maya';

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): The Invisible Rule: Non-Nullable Variables
// ----------------------------------------------------------------------------
// String name = 'Maya';
// name = null; // Error!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Question Mark (`?`): Nullable Variables
// ----------------------------------------------------------------------------
// String? nickname = null;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Question Mark (`?`): Nullable Variables
// ----------------------------------------------------------------------------
// String? nickname = null;   // Starts empty
// nickname = 'StarRunne';    // Gets a value
// nickname = null;           // Becomes empty again

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Doesn't Dart Allow `null` Everywhere?
// ----------------------------------------------------------------------------
// String name = 'Maya';
// print(name.length); // Prints 4

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Why Doesn't Dart Allow `null` Everywhere?
// ----------------------------------------------------------------------------
// String name = null;
// print(name.length); // Error!

// ----------------------------------------------------------------------------
// Example 1: Recognize: The Safe Check
// ----------------------------------------------------------------------------
void example1_theSafeCheck() {
  String? nickname = null;

  // Check whether the box contains a value.
  if (nickname != null) {
    print('Welcome back, $nickname!');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Recognize: The Safe Check
// ----------------------------------------------------------------------------
// if (nickname != null)

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Recognize: The Safe Check
// ----------------------------------------------------------------------------
// String? nickname = 'StarLord';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Recognize: The Safe Check
// ----------------------------------------------------------------------------
// Welcome back, StarLord!

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Secret Agent Profile
// ----------------------------------------------------------------------------
void example2_writeModifyTheSecret() {
  // 1. Create a Non-Nullable variable for the real name.
  String realName = 'James Bond';

  // 2. Create a Nullable variable for the code name.
  String? codeName = null;

  // 3. Print the agent's profile.
  print('--- AGENT PROFILE ---');
  print('Agent Name: $realName');

  // 4. Check whether the agent has a code name.
  if (codeName != null) {
    print('Code Name: $codeName');
  }

  // 5. The agency assigns the agent a code name.
  print('\n[AGENCY UPDATE: Code Name Assigned]');
  codeName = '007';

  // 6. Print the updated profile.
  print('\n--- UPDATED AGENT PROFILE ---');
  print('Agent Name: $realName');

  if (codeName != null) {
    print('Code Name: $codeName');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Sabotage! 🚨
// ----------------------------------------------------------------------------
// String realName = 'James Bond';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Sabotage! 🚨
// ----------------------------------------------------------------------------
// String realName = null;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Sabotage! 🚨
// ----------------------------------------------------------------------------
// String realName = 'James Bond';

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 8: The Empty Box: Understanding `null` and Non-Nullable Variables');
  print('============================================================');

  print('\n--- Example 1: Recognize: The Safe Check ---');
  example1_theSafeCheck();

  print('\n--- Example 2: ✍️ Write & Modify: The Secret Agent Profile ---');
  example2_writeModifyTheSecret();
}
