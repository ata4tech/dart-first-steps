// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 90: Escaping Callback Hell: Mastering `async` and `await`
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 90 - Escaping Callback Hell - Mastering async and await.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 👀 Recognize: Callback Hell
// ----------------------------------------------------------------------------
// void loadDashboard() {
//   // Step 1: Log in
//   loginUser().then((String userID) {
//
//     // Step 2: Get the profile using the user ID
//     getProfile(userID).then((String profileData) {
//
//       // Step 3: Get achievements using the profile data
//       getAchievements(profileData).then((List<String> achievements) {
//
//         // Finally, print the achievements
//         print('Achievements: $achievements');
//
//       });
//     });
//   });
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Hero: Linear Code with `await`
// ----------------------------------------------------------------------------
// Future<void> loadDashboard() async {
//
//   // Step 1: Wait for the user ID
//   String userID = await loginUser();
//
//   // Step 2: Use the ID and wait for the profile
//   String profileData = await getProfile(userID);
//
//   // Step 3: Use the profile data and wait for achievements
//   List<String> achievements = await getAchievements(profileData);
//
//   // Print the results
//   print('Achievements: $achievements');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): Why Do We Need `async`?
// ----------------------------------------------------------------------------
// Future<void> loadDashboard() async {

// ----------------------------------------------------------------------------
// Reference Snippet (Error demonstration snippet): The Cleanup Crew (`try`, `catch`, `finally`)
// ----------------------------------------------------------------------------
// Future<void> loadDashboard() async {
//   try {
//     String userID = await loginUser();
//     String profileData = await getProfile(userID);
//     List<String> achievements = await getAchievements(profileData);
//
//     print('Achievements: $achievements');
//
//   } catch (error) {
//     // Handle an error from any of the awaited operations
//     print('Dashboard Error: $error');
//
//   } finally {
//     // This code runs whether the operation succeeds or fails
//     print('Turning off loading animation...');
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Pizza and the Salad (`Future.wait`)
// ----------------------------------------------------------------------------
// // Wait 2 seconds for the pizza
// String food1 = await getPizza();
//
// // Then wait another 2 seconds for the salad
// String food2 = await getSalad();

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 🧠 Predict: The Pizza and the Salad (`Future.wait`)
// ----------------------------------------------------------------------------
// Future<void> prepareDinner() async {
//   print('Starting dinner prep...');
//
//   // Start both operations and wait for their results
//   List<String> results = await Future.wait([
//     getPizza(),
//     getSalad(),
//   ]);
//
//   print('Dinner is served: ${results[0]} and ${results[1]}!');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Game Initialization Sequence
// ----------------------------------------------------------------------------
// // Simulated asynchronous operations
//
// Future<String> getSaveFile() async {
//   await Future.delayed(Duration(seconds: 1));
//   return 'SaveFile_99';
// }
//
// Future<String> getPlayerStats(String saveFile) async {
//   await Future.delayed(Duration(seconds: 1));
//   return 'Level 50 Athlete (from $saveFile)';
// }
//
// Future<String> loadSoundEffects() async {
//   await Future.delayed(Duration(seconds: 2));
//   return 'Game Sound Effects';
// }
//
// Future<String> loadModels() async {
//   await Future.delayed(Duration(seconds: 2));
//   return 'Racing Car 3D Model';
// }
//
// void main() {
//   print('=== GAME LOADING ===');
//
//   // TODO 1: Make main() asynchronous
//   // Phase 1: Dependent Work
//
//   // TODO 2: Await getSaveFile() and store the result
//   // TODO 3: Await getPlayerStats(), passing it the save file
//
//   print('Phase 1 Complete. Stats loaded.');
//
//   // Phase 2: Independent Work
//   // TODO 4: Use Future.wait() to start loadSoundEffects()
//   // and loadModels() together. Store the results.
//
//   print('Phase 2 Complete. Assets loaded.');
//   // TODO 5: Print the player stats, music, and models
// }

// ----------------------------------------------------------------------------
// Shared Declarations: ✍️ Write & Modify: The Game Initialization Sequence (Starter Helper Declarations)
// ----------------------------------------------------------------------------
// Simulated asynchronous operations

Future<String> getSaveFile() async {
  await Future.delayed(Duration(seconds: 1));
  return 'SaveFile_99';
}

Future<String> getPlayerStats(String saveFile) async {
  await Future.delayed(Duration(seconds: 1));
  return 'Level 50 Athlete (from $saveFile)';
}

Future<String> loadSoundEffects() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Game Sound Effects';
}

Future<String> loadModels() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Racing Car 3D Model';
}

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
Future<void> example1_checkYourAnswerSolution() async {
  print('=== GAME LOADING ===');

  // Phase 1: Dependent Work
  String file = await getSaveFile();
  String stats = await getPlayerStats(file);

  print('Phase 1 Complete. Stats loaded.');

  // Phase 2: Independent Work
  List<String> assets = await Future.wait([
    loadSoundEffects(),
    loadModels(),
  ]);

  print('Phase 2 Complete. Assets loaded.');

  // Final Output
  print('Player Stats: $stats');
  print('Ready to play with ${assets[0]} and ${assets[1]}!');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 90: Escaping Callback Hell: Mastering `async` and `await`');
  print('============================================================');

  print('\n--- Exercise Solution: Check Your Answer! ---');
  await example1_checkYourAnswerSolution();
}
