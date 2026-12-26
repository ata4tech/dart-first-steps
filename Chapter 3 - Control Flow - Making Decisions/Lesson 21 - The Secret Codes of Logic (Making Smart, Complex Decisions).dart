// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 3 — Control Flow: Making Decisions
// Lesson:  Lesson 21: The Secret Codes of Logic: Combining Conditions and Logical Operators
// Run:     dart run "Chapter 3 - Control Flow - Making Decisions/Lesson 21 - The Secret Codes of Logic (Making Smart, Complex Decisions).dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 1. The Strict Guard: Logical AND (`&&`)
// ----------------------------------------------------------------------------
void example1_part1thestrictguard() {
  bool isCaptainKeyTurned = true;
  bool isCopilotKeyTurned = false;

  // The rocket launches only if BOTH keys are turned.
  if (isCaptainKeyTurned && isCopilotKeyTurned) {
    print("Engines ignited! 🚀 We have liftoff!");
  } else {
    print("Launch failed. Both keys must be turned.");
  }
}

// ----------------------------------------------------------------------------
// Example 2: 2. The Friendly Guard: Logical OR (`||`)
// ----------------------------------------------------------------------------
void example2_part2thefriendlyguard() {
  bool hasSunlight = false;      // It is cloudy today
  bool isBatteryCharged = true;  // The battery was charged last night

  if (hasSunlight || isBatteryCharged) {
    print("Hoverboard powered up! Ready to fly! 🛹");
  } else {
    print("Out of power. Time to walk.");
  }
}

// ----------------------------------------------------------------------------
// Example 3: 3. The Flipper: Logical NOT (`!`)
// ----------------------------------------------------------------------------
void example3_part3theflipperlogical() {
  bool isInvisible = true; // The spy is hidden!

  // Reverse the value of isInvisible.
  if (!isInvisible) {
    print("🚨 ALARM! Intruder detected!");
  } else {
    print("🤫 Silence. The spy sneaks past the guards.");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 3. The Flipper: Logical NOT (`!`)
// ----------------------------------------------------------------------------
// bool isInvisible = true;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 3. The Flipper: Logical NOT (`!`)
// ----------------------------------------------------------------------------
// bool isInvisible = false;

// ----------------------------------------------------------------------------
// Example 4: The Final Challenge: Space Station Security
// ----------------------------------------------------------------------------
void example4_theFinalChallengeSpace() {
  int age = 15;
  bool hasVipPass = true;
  bool hasSecurityBadge = false;

  // Check age AND (check for a pass or a badge).
  if (age >= 18 && (hasVipPass || hasSecurityBadge)) {
    print("Welcome to the VIP Command Center! 🌌");
  } else {
    print("Access Denied. Security bots deployed. 🤖");
  }
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 21: The Secret Codes of Logic: Combining Conditions and Logical Operators');
  print('============================================================');

  print('\n--- Example 1: 1. The Strict Guard: Logical AND (`&&`) ---');
  example1_part1thestrictguard();

  print('\n--- Example 2: 2. The Friendly Guard: Logical OR (`||`) ---');
  example2_part2thefriendlyguard();

  print('\n--- Example 3: 3. The Flipper: Logical NOT (`!`) ---');
  example3_part3theflipperlogical();

  print('\n--- Example 4: The Final Challenge: Space Station Security ---');
  example4_theFinalChallengeSpace();
}
