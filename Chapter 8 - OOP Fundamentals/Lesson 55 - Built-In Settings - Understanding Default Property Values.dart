// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 8 — OOP Fundamentals
// Lesson:  Lesson 55: Built-In Settings: Understanding Default Property Values
// Run:     dart run "Chapter 8 - OOP Fundamentals/Lesson 55 - Built-In Settings - Understanding Default Property Values.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Danger of the Question Mark (`?`)
// ----------------------------------------------------------------------------
// String? name;

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Default Player
// ----------------------------------------------------------------------------
class Player {
  // Each property starts with a default value
  String name = "Guest";
  int health = 100;
  int score = 0;
  bool isOnline = false;
}

void example1_recognizeTheDefaultPlayer() {
  // Create a new player
  Player newGamer = Player();

  // The player is ready to use!
  print("Welcome, ${newGamer.name}!");
  print("Health: ${newGamer.health} | Score: ${newGamer.score}");
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: Independent Settings
// ----------------------------------------------------------------------------
class Spaceship {
  int fuel = 100;
  bool shieldsActive = false;
}

void example2_predictIndependentSettings() {
  Spaceship ship1 = Spaceship();
  Spaceship ship2 = Spaceship();

  // Change Ship 1's settings
  ship1.shieldsActive = true;
  ship1.fuel = 50;

  // Check Ship 2's settings
  print("Ship 2 Shields: ${ship2.shieldsActive}");
  print("Ship 2 Fuel: ${ship2.fuel}");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The "False Default" Trap
// ----------------------------------------------------------------------------
// // ❌ A Poor Default
// class Car {
//   String licensePlate = "UNKNOWN";
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The "False Default" Trap
// ----------------------------------------------------------------------------
// String? licensePlate;

// ----------------------------------------------------------------------------
// Example 3: ✍️ Write & Modify: The Podcast App
// ----------------------------------------------------------------------------
class PodcastEpisode {
  // Default values for every new episode
  String title = "Untitled Episode";
  int durationMinutes = 0;
  bool isPublished = false;

  void printDetails() {
    print("--- Episode Info ---");
    print("Title: $title");
    print("Duration: $durationMinutes mins");

    // Display Live if published, or Draft otherwise
    // print("Status: ${isPublished ? 'Live' : 'Draft'}\n");

    if (isPublished) {
      print("Status: Live\n");
    } else {
      print("Status: Draft\n");
    }
  }
}

void example3_writeModifyThePodcast() {
  // 1. Create the first episode and customize it
  PodcastEpisode ep1 = PodcastEpisode();

  ep1.title = "Learning Dart OOP";
  ep1.durationMinutes = 45;
  ep1.isPublished = true;

  // 2. Create a second episode without changing its defaults
  PodcastEpisode ep2 = PodcastEpisode();

  // 3. Print the details of both episodes
  ep1.printDetails();
  ep2.printDetails();
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 55: Built-In Settings: Understanding Default Property Values');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Default Player ---');
  example1_recognizeTheDefaultPlayer();

  print('\n--- Example 2: 🧠 Predict: Independent Settings ---');
  example2_predictIndependentSettings();

  print('\n--- Example 3: ✍️ Write & Modify: The Podcast App ---');
  example3_writeModifyThePodcast();
}
