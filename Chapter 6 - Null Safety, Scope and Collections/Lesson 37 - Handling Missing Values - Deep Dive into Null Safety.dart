// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 37: Handling Missing Values: Deep Dive into Null Safety
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 37 - Handling Missing Values - Deep Dive into Null Safety.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Dart's Strict Rule: Non-Nullable by Default
// ----------------------------------------------------------------------------
// void main() {
//   String userName;
//   print(userName); // Error!
// }

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Waiting Game
// ----------------------------------------------------------------------------
void example1_recognizeTheWaitingGame() {
  // The '?' allows this variable to hold a String or null.
  String? playerNickname;
  print("The player's nickname is: $playerNickname");
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Spaceship Hangar
// ----------------------------------------------------------------------------
void example2_predictTheSpaceshipHangar() {
  String? chosenSpaceship;

  // If chosenSpaceship is null, use the backup spaceship.
  String shipToFly = chosenSpaceship ?? "Basic Star-Fighter";
  print("You are launching the $shipToFly!");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Spaceship Hangar
// ----------------------------------------------------------------------------
// String? chosenSpaceship = "Falcon";

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 3. The Safe Peek: The `?.` Operator
// ----------------------------------------------------------------------------
// String message = "Hello";
// print(message.length); // 5

// ----------------------------------------------------------------------------
// Example 3: 3. The Safe Peek: The `?.` Operator
// ----------------------------------------------------------------------------
void example3_part3thesafepeek() {
  String? notificationMessage;

  // Safely check the message length.
  print("Length of message: ${notificationMessage?.length}");
}

// ----------------------------------------------------------------------------
// Example 4: 4. The Security Check: Type Promotion
// ----------------------------------------------------------------------------
void example4_part4thesecuritycheck() {
  String? deliveryAddress = "12 Main Street";

  if (deliveryAddress != null) {
    // Dart knows deliveryAddress is not null here.
    print(deliveryAddress.toUpperCase());

  } else {
    print("No delivery address provided.");
  }
}

// ----------------------------------------------------------------------------
// Example 5: 5. DANGER ZONE: The `!` Operator
// ----------------------------------------------------------------------------
void example5_part5dangerzonethe() {
  int? rocketFuel = 100;

  // We tell Dart that rocketFuel is not null.
  int totalPower = rocketFuel! + 50;
  print("Power output: $totalPower");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 5. DANGER ZONE: The `!` Operator
// ----------------------------------------------------------------------------
// int? rocketFuel = null;
// int totalPower = rocketFuel! + 50;

// ----------------------------------------------------------------------------
// Example 6: 6. The IOU Note: The `late` Keyword
// ----------------------------------------------------------------------------
void example6_part6theiounote() {
  // We promise to assign a value before using this variable.
  late String reportTitle;

  // We do some other work first.
  print("Preparing the monthly report...");

  // Now we assign the value.
  reportTitle = "Monthly Sales Report";

  // The variable is ready to use.
  print("Report ready: $reportTitle");
}

// ----------------------------------------------------------------------------
// Example 7: ✍️ Write & Modify: Finding a Product
// ----------------------------------------------------------------------------
// 1. This function can return a String or null.
String? searchForProduct(int shelfNumber) {
  if (shelfNumber == 3) {
    return "Wireless Mouse"; // Product found!
  }
  return null; // The product isn't available here.
}

void example7_writeModifyFindingA() {
  print("Searching shelf 1...");

  // 2. Store the search result.
  String? foundItem = searchForProduct(1);

  // 3. Use a backup message if nothing was found.
  String report = foundItem ?? "Product not found.";

  print("Search result: $report");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// print("Searching shelf 1...");
//
// // 2. Store the search result.
// String? foundItem = searchForProduct(1);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// print("Searching shelf 3...");
//
// // 2. Store the search result.
// String? foundItem = searchForProduct(3);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 37: Handling Missing Values: Deep Dive into Null Safety');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Waiting Game ---');
  example1_recognizeTheWaitingGame();

  print('\n--- Example 2: 🧠 Predict: The Spaceship Hangar ---');
  example2_predictTheSpaceshipHangar();

  print('\n--- Example 3: 3. The Safe Peek: The `?.` Operator ---');
  example3_part3thesafepeek();

  print('\n--- Example 4: 4. The Security Check: Type Promotion ---');
  example4_part4thesecuritycheck();

  print('\n--- Example 5: 5. DANGER ZONE: The `!` Operator ---');
  example5_part5dangerzonethe();

  print('\n--- Example 6: 6. The IOU Note: The `late` Keyword ---');
  example6_part6theiounote();

  print('\n--- Example 7: ✍️ Write & Modify: Finding a Product ---');
  example7_writeModifyFindingA();
}
