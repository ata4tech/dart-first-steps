// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 13 — Precision Error Engineering: Custom Exceptions, Propagation, and Beyond
// Lesson:  Lesson 84: The Relay Race: Understanding Exception Propagation and `rethrow`
// Run:     dart run "Chapter 13 - Precision Error Engineering - Custom Exceptions, Propagation, and Beyond/Lesson 84 - The Relay Race - Understanding Exception Propagation and rethrow.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: Recognize: The Bubbling Error
// ----------------------------------------------------------------------------
// 1. The Kitchen (Deepest Layer)
void cook() {
  // Something goes wrong!
  throw Exception("The pizza is burned to a crisp!");
}

// 2. The Middle Layer
void chef() {
  // Calls cook(), but does not handle its error.
  cook();
}

void example1_theBubblingError() {
  print("=== RESTAURANT OPEN ===");

  // The waiter is ready to handle the error.
  try {
    chef();
  } catch (e) {
    print("Waiter: I am so sorry! $e");
  }
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Middleman
// ----------------------------------------------------------------------------
void openTreasureChest() {
  throw Exception("The lock is jammed!");
}

void treasureRoom() {
  try {
    openTreasureChest();
  } catch (e) {
    // Record the problem in the local log.
    print("LOG: A player tried to open a broken chest.");

    // Pass the same exception to the calling function.
    rethrow;
  }
}

void example2_predictTheMiddleman() {
  try {
    treasureRoom();
  } catch (e) {
    print("UI: Sorry player, this chest is broken.");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Security Vault
// ----------------------------------------------------------------------------
// // A custom exception to make our errors readable!
// class SecurityBreachException implements Exception {
//   final String message;
//
//   SecurityBreachException(this.message);
//
//   @override
//   String toString() => "🚨 BREACH: $message";
// }
//
// // 1. The Deepest Layer
// void scanBadge(String badgeID) {
//   print("Scanner: Checking badge $badgeID...");
//   if (badgeID != "GOLD_VIP") {
//     // TODO 1: Throw a SecurityBreachException
//     // with the message "Invalid Badge!"
//   }
//   print("Scanner: Access Granted.");
// }
//
// // 2. The Middle Layer
// void securityDesk(String badgeID) {
//   try {
//     scanBadge(badgeID);
//   } catch (e) {
//     // TODO 2: Print this security log:
//     // "SECURITY DESK LOG: Intruder detected!"
//
//     // TODO 3: Pass the same exception to the Warden!
//   }
// }
//
// // 3. The Top Layer
// void main() {
//   print("=== VAULT SYSTEM ONLINE ===");
//   try {
//     // TODO 4: Call securityDesk() with "FAKE_ID".
//   } on SecurityBreachException catch (e) {
//     print("WARDEN DASHBOARD: Locking all doors! Reason: $e");
//   } catch (e) {
//     print("WARDEN DASHBOARD: Unknown system failure.");
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// if (badgeID != "GOLD_VIP") {
//   throw SecurityBreachException("Invalid Badge!");
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): Check Your Answer
// ----------------------------------------------------------------------------
// } catch (e) {
//   print("SECURITY DESK LOG: Intruder detected!");
//   rethrow;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Abbreviated code snippet): Check Your Answer
// ----------------------------------------------------------------------------
// try {
//   securityDesk("FAKE_ID");
// } on SecurityBreachException catch (e) {
//   // ...
// }

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 84: The Relay Race: Understanding Exception Propagation and `rethrow`');
  print('============================================================');

  print('\n--- Example 1: Recognize: The Bubbling Error ---');
  example1_theBubblingError();

  print('\n--- Example 2: 🧠 Predict: The Middleman ---');
  example2_predictTheMiddleman();
}
