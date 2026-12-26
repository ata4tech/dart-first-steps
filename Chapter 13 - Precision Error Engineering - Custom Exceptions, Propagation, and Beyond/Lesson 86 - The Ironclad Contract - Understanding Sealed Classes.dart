// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 13 — Precision Error Engineering: Custom Exceptions, Propagation, and Beyond
// Lesson:  Lesson 86: The Ironclad Contract: Understanding Sealed Classes
// Run:     dart run "Chapter 13 - Precision Error Engineering - Custom Exceptions, Propagation, and Beyond/Lesson 86 - The Ironclad Contract - Understanding Sealed Classes.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 👀 Recognize: Building the Menu
// ----------------------------------------------------------------------------
// // 1. Create a sealed parent class
// sealed class OrderStatus {}
//
// // 2. Define the possible order states
// class Processing extends OrderStatus {}
//
// class Shipped extends OrderStatus {
//   final String trackingNumber;
//
//   Shipped(this.trackingNumber);
// }
//
// class Delivered extends OrderStatus {}
//
// class Cancelled extends OrderStatus {
//   final String reason;
//
//   Cancelled(this.reason);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 🧠 Predict: The Exhaustive Switch
// ----------------------------------------------------------------------------
// void displayStatusToUser(OrderStatus currentStatus) {
//   switch (currentStatus) {
//     case Processing():
//       print("Your pizza is in the oven!");
//
//     case Shipped():
//       print("Your pizza is on its way!");
//
//     case Delivered():
//       print("Enjoy your meal!");
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 🧠 Predict: The Exhaustive Switch
// ----------------------------------------------------------------------------
// void displayStatusToUser(OrderStatus currentStatus) {
//   switch (currentStatus) {
//     case Processing():
//       print("Your pizza is in the oven!");
//
//     case Shipped():
//       print("Your pizza is on its way!");
//
//     case Delivered():
//       print("Enjoy your meal!");
//
//     case Cancelled():
//       print("Your order was cancelled.");
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 💡 A Cleaner Way to Access Object Properties
// ----------------------------------------------------------------------------
// case Shipped():
//   print("Tracking: ${currentStatus.trackingNumber}");

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 💡 A Cleaner Way to Access Object Properties
// ----------------------------------------------------------------------------
// case Shipped shippedStatus:
//   print("Tracking: ${shippedStatus.trackingNumber}");

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 💡 A Cleaner Way to Access Object Properties
// ----------------------------------------------------------------------------
// case Shipped shippedStatus:
//   print("Tracking: ${shippedStatus.trackingNumber}");

// ----------------------------------------------------------------------------
// Reference Snippet (Superseded by updated version below): Creating the `LoginResult` Family
// ----------------------------------------------------------------------------
// // 1. The Sealed Parent
// sealed class LoginResult {}

// ----------------------------------------------------------------------------
// Shared Declarations: Creating the `LoginResult` Family
// ----------------------------------------------------------------------------
// 1. The Sealed Parent
sealed class LoginResult {}

// 2. The Two Possible Outcomes
class LoginSuccess extends LoginResult {
  final String username;

  LoginSuccess(this.username);
}

class LoginFailure extends LoginResult {
  final String errorMessage;

  LoginFailure(this.errorMessage);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Writing the Login Function
// ----------------------------------------------------------------------------
// LoginResult authenticate(String password) {
//   if (password != "pizza123") {
//     return LoginFailure("Incorrect password.");
//   }
//   return LoginSuccess("Player99");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: UNDEFINED_FUNCTION)): Handling the Login Result
// ----------------------------------------------------------------------------
// void main() {
//   LoginResult result = authenticate("hello");
//
//   switch (result) {
//     case LoginSuccess success:
//       print("Welcome to the game, ${success.username}!");
//
//     case LoginFailure failure:
//       print("Access Denied: ${failure.errorMessage}");
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): Your Task
// ----------------------------------------------------------------------------
// // TODO 1: Create a sealed class named NetworkState.
// // Give it an empty const constructor.
//
//
// // TODO 2: Create a class named Loading that extends NetworkState.
// // It does not need any properties.
//
//
// // TODO 3: Create a class named Success that extends NetworkState.
// // Add a final String property named downloadedData.
// // Create a constructor to initialize it.
//
//
// // TODO 4: Create a class named Failure that extends NetworkState.
// // Add a final int property named errorCode.
// // Create a constructor to initialize it.
//
//
// // This function displays the appropriate screen.
// void renderScreen(NetworkState currentState) {
//   print("=== GAME SCREEN ===");
//
//   // TODO 5: Write an exhaustive switch statement.
//   // Loading: Print "⏳ Downloading assets..."
//   // Success: Print the downloaded data.
//   // Failure: Print the error code.
//
// }
//
// void main() {
//   // Simulate a failed download with error code 404.
//   NetworkState testState = const Failure(404);
//
//   renderScreen(testState);
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer
// ----------------------------------------------------------------------------
// 1. The Sealed Parent
sealed class NetworkState {
  const NetworkState();
}

// 2, 3, and 4. The Three Possible States
class Loading extends NetworkState {
  const Loading();
}

class Success extends NetworkState {
  final String downloadedData;

  const Success(this.downloadedData);
}

class Failure extends NetworkState {
  final int errorCode;

  const Failure(this.errorCode);
}

// 5. Handle Every Possible State
void renderScreen(NetworkState currentState) {
  print("=== GAME SCREEN ===");

  switch (currentState) {
    case Loading():
      print("⏳ Downloading assets...");

    case Success success:
      print("✅ Play Game! Data: ${success.downloadedData}");

    case Failure failure:
      print("❌ Connection Lost. Error Code: ${failure.errorCode}");
  }
}

void example1_checkYourAnswerSolution() {
  // Simulate a failed download with error code 404.
  NetworkState testState = const Failure(404);

  renderScreen(testState);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Test Your Code
// ----------------------------------------------------------------------------
// === GAME SCREEN ===
// ❌ Connection Lost. Error Code: 404

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 86: The Ironclad Contract: Understanding Sealed Classes');
  print('============================================================');

  print('\n--- Exercise Solution: Check Your Answer ---');
  example1_checkYourAnswerSolution();
}
