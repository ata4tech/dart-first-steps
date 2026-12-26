// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 38: Building Crash-Resistant Apps: Practical Null Safety Patterns
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 38 - Building Crash-Resistant Apps - Practical Null Safety Patterns.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Gamer Profile
// ----------------------------------------------------------------------------
void example1_recognizeTheGamerProfile() {
  // Commander Nova provided all her information
  String? novaName = "Commander Nova";
  int? novaLevel = 99;
  String? novaTitle = "Galaxy Champion";

  // The rookie provided only a name
  String? rookieName = "SpaceDude";
  int? rookieLevel;
  String? rookieTitle;

  // Display Nova's profile
  print("=== Player 1 ===");
  print("Name: ${novaName ?? 'Unknown Player'}");
  print("Level: ${novaLevel ?? 0}");
  print("Title: ${novaTitle ?? 'Beginner'}");

  // Display the rookie's profile
  print("\n=== Player 2 ===");
  print("Name: ${rookieName ?? 'Unknown Player'}");
  print("Level: ${rookieLevel ?? 0}");
  print("Title: ${rookieTitle ?? 'Beginner'}");
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Bouncer (Early Return)
// ----------------------------------------------------------------------------
void enterTournament(String? vipTicket) {
  // Check whether the ticket is missing
  if (vipTicket == null) {
    print("Access Denied: You need a ticket to enter.");
    return; // Stop the function immediately
  }

  // This line runs only if the ticket is not null
  print("Access Granted! Scanning ticket: ${vipTicket.toUpperCase()}");
}

void example2_predictTheBouncerEarly() {
  enterTournament("Golden Pass");
  enterTournament(null);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Can We Use `vipTicket` Without `?`
// ----------------------------------------------------------------------------
// vipTicket.toUpperCase()

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why Can We Use `vipTicket` Without `?`
// ----------------------------------------------------------------------------
// if (vipTicket == null) {
//   return;
// }

// ----------------------------------------------------------------------------
// Example 3: The Try-Recover Pattern (Handling Bad Inputs)
// ----------------------------------------------------------------------------
void example3_theTryRecoverPattern() {
  String? playerInput = "Twelve";

  // Try to convert the input into an integer
  int playerAge = int.tryParse(playerInput ?? "") ?? 18;
  print("Player registered with age: $playerAge");
}

// ----------------------------------------------------------------------------
// Example 4: ✍️ Write & Modify: The Smart Robot Greeter
// ----------------------------------------------------------------------------
// This function always returns a String
String generateGreeting(String? name) {

  // Rule 1: Check for a missing or empty name
  if (name == null || name == "") {
    return "Hello, Guest!";
  }

  // Dart knows that name is not null here.
  // We can safely access its length.

  // Rule 2: Short names
  if (name.length < 3) {
    return "Hi, $name!";
  }

  // Rule 3: Names with 3 or more characters
  return "Welcome to the base, $name!";
}

void example4_writeModifyTheSmart() {
  print(generateGreeting("Commander Oliver"));
  print(generateGreeting("Jo"));
  print(generateGreeting(""));
  print(generateGreeting(null));
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// print(generateGreeting("Admin"));

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 38: Building Crash-Resistant Apps: Practical Null Safety Patterns');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Gamer Profile ---');
  example1_recognizeTheGamerProfile();

  print('\n--- Example 2: 🧠 Predict: The Bouncer (Early Return) ---');
  example2_predictTheBouncerEarly();

  print('\n--- Example 3: The Try-Recover Pattern (Handling Bad Inputs) ---');
  example3_theTryRecoverPattern();

  print('\n--- Example 4: ✍️ Write & Modify: The Smart Robot Greeter ---');
  example4_writeModifyTheSmart();
}
