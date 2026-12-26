// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 12 — Advanced OOP Concepts in Dart
// Lesson:  Lesson 77: The Smart Manager: Understanding Factory Constructors
// Run:     dart run "Chapter 12 - Advanced OOP Concepts in Dart/Lesson 77 - The Smart Manager - Understanding Factory Constructors.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Gatekeeper
// ----------------------------------------------------------------------------
class Rectangle {
  final int length;
  final int width;

  // 1. The Private Constructor
  Rectangle._internal(this.length, this.width);

  // 2. The Factory Constructor
  factory Rectangle(int length, int width) {
    // Check whether the dimensions are valid
    if (length <= 0 || width <= 0) {
      print('Warning: Invalid dimensions. Creating a 1x1 rectangle.');

      // Return a rectangle with safe dimensions
      return Rectangle._internal(1, 1);
    }

    // The dimensions are valid, so create the requested rectangle
    return Rectangle._internal(length, width);
  }
}

void example1_recognizeTheGatekeeper() {
  // Request a rectangle with invalid dimensions
  Rectangle badBox = Rectangle(-5, -10);

  // Output: Warning: Invalid dimensions. Creating a 1x1 rectangle.

  print('Length is: ${badBox.length}');
  // Output: Length is: 1
}

// ----------------------------------------------------------------------------
// Example 2: The Strict Manager (Failing Fast)
// ----------------------------------------------------------------------------
class BankAccount {
  final String accountId;
  BankAccount._internal(this.accountId);

  factory BankAccount(String accountId) {
    // Remove accidental spaces from the beginning and end
    String cleanedId = accountId.trim();

    if (cleanedId.isEmpty) {
      // Reject the request
      throw ArgumentError('Account ID cannot be empty!');
    }
    return BankAccount._internal(cleanedId);
  }
}

void example2_theStrictManagerFailing() {
  // This request will throw an error
  BankAccount fakeAccount = BankAccount('    ');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Translator Manager (`fromMap`)
// ----------------------------------------------------------------------------
// {
//   'username': 'Alex',
//   'level': 5
// }

// ----------------------------------------------------------------------------
// Example 3: The Translator Manager (`fromMap`)
// ----------------------------------------------------------------------------
class UserProfile {
  final String username;
  final int level;
  UserProfile._internal(this.username, this.level);

  // The Translator Manager
  factory UserProfile.fromMap(Map<String, dynamic> internetData) {
    // Extract the values and create a UserProfile object
    return UserProfile._internal(
      internetData['username'] as String,
      internetData['level'] as int,
    );
  }
}

void example3_theTranslatorManagerFrommap() {
  // Data received from an external source
  Map<String, dynamic> rawData = {
    'username': 'DragonSlayer',
    'level': 42,
  };

  // Convert the Map into a Dart object
  UserProfile player = UserProfile.fromMap(rawData);
  print('Welcome, ${player.username}!');
  // Output: Welcome, DragonSlayer!
}

// ----------------------------------------------------------------------------
// Example 4: 🧠 Predict: The Recycling Manager (Caching)
// ----------------------------------------------------------------------------
class AppColor {
  final String colorName;

  // A shared drawer for previously created colors
  static final Map<String, AppColor> _cache = {};
  AppColor._internal(this.colorName);

  // The Recycling Manager
  factory AppColor(String requestedColor) {
    // Step 1: Check whether this color already exists
    if (_cache.containsKey(requestedColor)) {
      print('Recycling existing color...');
      return _cache[requestedColor]!;
    }

    // Step 2: Create a new color object
    print('Building brand new color...');
    AppColor newObject = AppColor._internal(requestedColor);

    // Step 3: Save it for future requests
    _cache[requestedColor] = newObject;
    return newObject;
  }
}

void example4_predictTheRecyclingManager() {
  AppColor c1 = AppColor('Red');
  AppColor c2 = AppColor('Blue');
  AppColor c3 = AppColor('Red');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Recycling Manager (Caching)
// ----------------------------------------------------------------------------
// print(identical(c1, c3)); // true

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Secure Email System
// ----------------------------------------------------------------------------
// class Email {
//   final String address;
//
//   // 1. The Private Constructor
//   Email._internal(this.address);
//
//   // 2. The Factory Constructor
//   factory Email(String rawInput) {
//     // TODO 1: Remove extra spaces and convert the text to lowercase
//     String cleaned = rawInput.trim().toLowerCase();
//
//     // TODO 2: Throw an ArgumentError if the text is empty
//
//
//     // TODO 3: Throw an ArgumentError if the text does not contain '@'
//     // Hint: Use !cleaned.contains('@')
//
//
//     // TODO 4: Create and return the Email object
//
//   }
// }
//
// void main() {
//   print('=== SECURE REGISTRATION ===');
//
//   // Test 1: A messy but valid email
//   Email validEmail = Email('   ALEX@GMAIL.COM   ');
//   print('Successfully registered: ${validEmail.address}');
//
//   // Test 2: An invalid email
//   // try-catch prevents the unhandled error from stopping the program
//   try {
//     Email hackerEmail = Email('not_an_email.com');
//   } catch (e) {
//     print('Security Alert: $e');
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
//     // 2. Empty Check
//     if (cleaned.isEmpty) {
//       throw ArgumentError('Email cannot be empty!');
//     }
//
//     // 3. Symbol Check
//     if (!cleaned.contains('@')) {
//       throw ArgumentError('Email must contain an '@' symbol!');
//     }
//
//     // 4. Create and return the object
//     return Email._internal(cleaned);

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 77: The Smart Manager: Understanding Factory Constructors');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Gatekeeper ---');
  example1_recognizeTheGatekeeper();

  print('\n--- Example 2: The Strict Manager (Failing Fast) ---');
  example2_theStrictManagerFailing();

  print('\n--- Example 3: The Translator Manager (`fromMap`) ---');
  example3_theTranslatorManagerFrommap();

  print('\n--- Example 4: 🧠 Predict: The Recycling Manager (Caching) ---');
  example4_predictTheRecyclingManager();
}
