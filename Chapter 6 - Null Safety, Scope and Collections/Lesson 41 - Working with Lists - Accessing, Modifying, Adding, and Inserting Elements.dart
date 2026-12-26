// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 41: Working with Lists: Accessing, Modifying, Adding, and Inserting Elements
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 41 - Working with Lists - Accessing, Modifying, Adding, and Inserting Elements.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Secret: The Index Number (Zero-Based Counting)
// ----------------------------------------------------------------------------
// List<String> toys = ["Rocket", "Alien", "Laser", "Moon Rover"];

// ----------------------------------------------------------------------------
// Example 1: Operation 1: Reading an Item
// ----------------------------------------------------------------------------
void example1_operation1ReadingAn() {
  List<String> toys = ["Rocket", "Alien", "Laser", "Moon Rover"];

  // Get the item at index 2
  String favoriteToy = toys[2];
  print("I grabbed the $favoriteToy!");
}

// ----------------------------------------------------------------------------
// Example 2: Operation 2: Modifying an Item (The Swap)
// ----------------------------------------------------------------------------
void example2_operation2ModifyingAn() {
  List<String> toys = ["Rocket", "Alien", "Laser"];
  print("Before: $toys");

  // Replace the item at index 1
  toys[1] = "Comet";
  print("After: $toys");
}

// ----------------------------------------------------------------------------
// Example 3: Operation 3: Adding to the End (`.add()`)
// ----------------------------------------------------------------------------
void example3_operation3AddingTo() {
  List<String> toys = ["Rocket", "Alien"];

  // Add a new toy to the end
  toys.add("Satellite");
  print("Updated toys: $toys");
}

// ----------------------------------------------------------------------------
// Example 4: Operation 4: Inserting into the Middle (`.insert()`)
// ----------------------------------------------------------------------------
void example4_operation4InsertingInto() {
  List<String> toys = ["Rocket", "Alien", "Laser"];

  // Insert "Starship" at index 0
  toys.insert(0, "Starship");
  print("Updated toys: $toys");
}

// ----------------------------------------------------------------------------
// Example 5: 🧠 Predict: The Empty Seat
// ----------------------------------------------------------------------------
void example5_predictTheEmptySeat() {
  List<String> planets = ["Mars", "Venus", "Jupiter"];

  // What happens here?
  print(planets[3]);
}

// ----------------------------------------------------------------------------
// Example 6: The Convenient Shortcuts: `.first` and `.last`
// ----------------------------------------------------------------------------
void example6_theConvenientShortcutsFirst() {
  List<String> planets = ["Mars", "Venus", "Jupiter", "Saturn"];

  // Get the first item
  print(planets.first);

  // Get the last item
  print(planets.last);
}

// ----------------------------------------------------------------------------
// Example 7: ✍️ Write & Modify: The Task Manager
// ----------------------------------------------------------------------------
void example7_writeModifyTheTask() {
  // 1. Create the starting List
  List<String> tasks = [
    "Check Engine",
    "Update Logs",
    "Scan Planet"
  ];

  print("Morning Tasks: $tasks\n");

  // 2. Add a task to the end
  tasks.add("Eat Lunch");
  print("After adding lunch: $tasks");

  // 3. Insert an urgent task at index 1
  tasks.insert(1, "URGENT: Asteroid Warning!");
  print("After urgent insert: $tasks");

  // 4. Replace the first task
  tasks[0] = "Engine Checked";
  print("After completion: $tasks\n");

  // 5. Read the first and last tasks
  print("Current Top Priority: ${tasks.first}");
  print("Final Task of the Day: ${tasks.last}");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify it
// ----------------------------------------------------------------------------
// tasks[2] = "Logs Updated";

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 41: Working with Lists: Accessing, Modifying, Adding, and Inserting Elements');
  print('============================================================');

  print('\n--- Example 1: Operation 1: Reading an Item ---');
  example1_operation1ReadingAn();

  print('\n--- Example 2: Operation 2: Modifying an Item (The Swap) ---');
  example2_operation2ModifyingAn();

  print('\n--- Example 3: Operation 3: Adding to the End (`.add()`) ---');
  example3_operation3AddingTo();

  print('\n--- Example 4: Operation 4: Inserting into the Middle (`.insert()`) ---');
  example4_operation4InsertingInto();

  print('\n--- Example 5: 🧠 Predict: The Empty Seat ---');
  example5_predictTheEmptySeat();

  print('\n--- Example 6: The Convenient Shortcuts: `.first` and `.last` ---');
  example6_theConvenientShortcutsFirst();

  print('\n--- Example 7: ✍️ Write & Modify: The Task Manager ---');
  example7_writeModifyTheTask();
}
