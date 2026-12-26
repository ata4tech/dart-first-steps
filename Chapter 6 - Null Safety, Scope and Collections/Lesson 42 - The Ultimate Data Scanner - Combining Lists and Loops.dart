// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 42: The Ultimate Data Scanner: Combining Lists and Loops
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 42 - The Ultimate Data Scanner - Combining Lists and Loops.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Level 1: Variables in the Brackets
// ----------------------------------------------------------------------------
// String favoriteToy = toys[2];

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Jukebox
// ----------------------------------------------------------------------------
void example1_recognizeTheJukebox() {
  List<String> songs = ["Bird Symphony", "Tree Rock", "Ocean Beats"];

  // The user selects song number 1
  int songChoice = 1;

  // Use the variable to access the selected song
  String nowPlaying = songs[songChoice];
  print("Now Playing: $nowPlaying 🎵");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 👀 Recognize: The Jukebox
// ----------------------------------------------------------------------------
// String nowPlaying = songs[songChoice];

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Safe Bouncer
// ----------------------------------------------------------------------------
void example2_predictTheSafeBouncer() {
  List<String> menu = ["Pizza", "Burger", "Salad", "Soup"];

  // The user enters an invalid index
  int userChoice = 5;

  // Check whether the index is valid
  if (userChoice >= 0 && userChoice < menu.length) {

    // The choice is valid, so access the List
    String selectedFood = menu[userChoice];
    print("Preparing your $selectedFood! 👨‍🍳");

  } else {
    print("Error: We don't have item number $userChoice on the menu.");
  }
}

// ----------------------------------------------------------------------------
// Example 3: The Classic `for` Loop (The Numbered Scanner)
// ----------------------------------------------------------------------------
void example3_theClassicForLoop() {
  List<String> heroes = ["Batman", "Superman", "Wonder Woman"];

  print("Choose your hero:");

  // Start at index 0 and move forward through the List
  for (int i = 0; i < heroes.length; i++) {

    // Print the index and the item at that index
    print("$i) ${heroes[i]}");
  }
}

// ----------------------------------------------------------------------------
// Example 4: The `for-in` Loop (The Clean Conveyor Belt)
// ----------------------------------------------------------------------------
void example4_theForInLoop() {
  List<String> fruits = ["Apple", "Banana", "Cherry"];
  print("Shopping List:");

  // Get each fruit from the List, one at a time
  for (String fruit in fruits) {
    print("- $fruit");
  }
}

// ----------------------------------------------------------------------------
// Example 5: ✍️ Write & Modify: The Hacker Scanner
// ----------------------------------------------------------------------------
void example5_writeModifyTheHacker() {
  // A List of files on the computer
  List<String> systemFiles = ["Data", "Photo", "VIRUS", "Music", "VIRUS"];

  int deletedCount = 0;
  print("Scanning system...\n");

  // 1. Check every file using a for loop
  for (int i = 0; i < systemFiles.length; i++) {

    // 2. Get the file at the current index
    String currentFile = systemFiles[i];

    // 3. Check whether the file is dangerous
    if (currentFile == "VIRUS") {
      print("🚨 Danger! Virus found at index $i! Cleaning...");

      systemFiles[i] = "CLEANED_FILE";
      deletedCount++;

    } else {
      print("✅ File '$currentFile' is safe.");
    }
  }
  print("\nScan complete. Cleaned $deletedCount viruses.");
  print("Final System State: $systemFiles");
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 42: The Ultimate Data Scanner: Combining Lists and Loops');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Jukebox ---');
  example1_recognizeTheJukebox();

  print('\n--- Example 2: 🧠 Predict: The Safe Bouncer ---');
  example2_predictTheSafeBouncer();

  print('\n--- Example 3: The Classic `for` Loop (The Numbered Scanner) ---');
  example3_theClassicForLoop();

  print('\n--- Example 4: The `for-in` Loop (The Clean Conveyor Belt) ---');
  example4_theForInLoop();

  print('\n--- Example 5: ✍️ Write & Modify: The Hacker Scanner ---');
  example5_writeModifyTheHacker();
}
