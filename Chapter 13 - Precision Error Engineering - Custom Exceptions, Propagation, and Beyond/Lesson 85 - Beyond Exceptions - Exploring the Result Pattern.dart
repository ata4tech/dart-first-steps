// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 13 — Precision Error Engineering: Custom Exceptions, Propagation, and Beyond
// Lesson:  Lesson 85: Beyond Exceptions: Exploring the `Result` Pattern
// Run:     dart run "Chapter 13 - Precision Error Engineering - Custom Exceptions, Propagation, and Beyond/Lesson 85 - Beyond Exceptions - Exploring the Result Pattern.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Returning the Outcome
// ----------------------------------------------------------------------------
// The function returns a message describing the login result.
String checkPassword(String password) {
  if (password != "pizza123") {
    return "Incorrect password. Please try again.";
  }

  return "Welcome to the secret club!";
}

void example1_recognizeReturningTheOutcome() {
  // No try/catch is needed!
  String loginOutcome = checkPassword("hello");

  print(loginOutcome);
  // Output: Incorrect password. Please try again.
}

// ----------------------------------------------------------------------------
// Example 2: Using a Record to Carry the Result
// ----------------------------------------------------------------------------
// A Record containing an optional user and an optional error message.
({String? user, String? errorMessage}) login(String password) {

  if (password != "pizza123") {
    // Login failed: no user, but an error message is available.
    return (
      user: null,
      errorMessage: "Incorrect password."
    );
  }

  // Login succeeded: the user is available, but there is no error.
  return (
    user: "Alex",
    errorMessage: null
  );
}

void example2_usingARecordTo() {
  // Unpack the Record into two variables.
  var (:user, :errorMessage) = login("hello");

  if (errorMessage != null) {
    print("UI Alert: $errorMessage");
  } else {
    print("UI Alert: Welcome back, $user!");
  }
}

// ----------------------------------------------------------------------------
// Example 3: Building a Complete Login System
// ----------------------------------------------------------------------------
// 1. Define the Result Record as the function's return type.
({String? userName, String? error}) authenticateUser(
    String email, String password) {

  const String dbEmail = "alex@store.com";
  const String dbPassword = "securePass123";

  // Check 1: Does the email exist?
  if (email != dbEmail) {
    return (
      userName: null,
      error: "No account found for $email."
    );
  }

  // Check 2: Is the password correct?
  if (password != dbPassword) {
    return (
      userName: null,
      error: "Incorrect password."
    );
  }

  // Both checks passed!
  return (
    userName: "Alex",
    error: null
  );
}

void example3_buildingACompleteLogin() {
  print("=== ACCOUNT LOGIN SYSTEM ===");

  // 2. Call the function and unpack the returned Record.
  var (:userName, :error) =
      authenticateUser("alex@store.com", "wrongPass");

  // 3. Check the result and decide what to display.
  if (error != null) {
    print("❌ Login Failed: $error");
  } else {
    print("✅ Welcome back, $userName!");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Online Store
// ----------------------------------------------------------------------------
// // 1. Notice the return type: a Record with a nullable "item" and "error".
// ({String? item, String? error}) buyProduct(int customerBalance) {
//
//   int productPrice = 500;
//
//   // TODO 2: Check whether the customer has enough money.
//   if (customerBalance < productPrice) {
//
//     // TODO 3: Return a Record with a null item
//     // and an error message explaining the problem.
//     return (
//       // Complete this Record!
//     );
//   }
//
//   // TODO 4: Return a Record containing the product name
//   // and a null error.
//   return (
//     // Complete this Record!
//   );
// }
//
// void main() {
//   print("=== WELCOME TO THE ONLINE STORE ===");
//
//   // TODO 5: Call buyProduct with 200.
//   // Unpack the returned Record into (:item, :error).
//
//
//   // TODO 6: Check whether error is not null.
//   // If it contains a message, print it.
//   // Otherwise, print "You purchased a $item!".
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer
// ----------------------------------------------------------------------------
// 1. Define the Result Record.
({String? item, String? error}) buyProduct(int customerBalance) {
  int productPrice = 500;

  // 2 & 3. Handle insufficient balance.
  if (customerBalance < productPrice) {
    return (
      item: null,
      error: "Insufficient balance! You need $productPrice."
    );
  }

  // 4. Return the successful result.
  return (
    item: "Laptop",
    error: null
  );
}

void example4_checkYourAnswerSolution() {
  print("=== WELCOME TO THE ONLINE STORE ===");

  // 5. Unpack the returned Record.
  var (:item, :error) = buyProduct(200);

  // 6. Check the result.
  if (error != null) {
    print("Store Message: $error");
  } else {
    print("You purchased a $item!");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// var (:item, :error) = buyProduct(1000);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 85: Beyond Exceptions: Exploring the `Result` Pattern');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Returning the Outcome ---');
  example1_recognizeReturningTheOutcome();

  print('\n--- Example 2: Using a Record to Carry the Result ---');
  example2_usingARecordTo();

  print('\n--- Example 3: Building a Complete Login System ---');
  example3_buildingACompleteLogin();

  print('\n--- Exercise Solution: Check Your Answer ---');
  example4_checkYourAnswerSolution();
}
