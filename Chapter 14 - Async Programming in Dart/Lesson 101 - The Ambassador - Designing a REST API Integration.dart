// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 101: The Ambassador: Designing a REST API Integration
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 101 - The Ambassador - Designing a REST API Integration.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Shared Declarations: 👀 Recognize: The Configuration Class
// ----------------------------------------------------------------------------
// File: config.dart

class Config {
  // Prevent creating objects from this class.
  Config._();

  // Use a fake key while practicing!
  static const String apiKey = 'FAKE_KEY_123';

  static const String host = 'api.weatherapi.com';
  static const String path = '/v1/forecast.json';
}

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Envelope Builder
// ----------------------------------------------------------------------------
// [Book Multi-File Reference] import 'config.dart';
void example1_predictTheEnvelopeBuilder() {
  String userZip = '90210';

  // Build the request address
  Uri requestUri = Uri.https(
    Config.host,
    Config.path,
    {
      'key': Config.apiKey,
      'q': userZip,
      'days': '3',
    },
  );

  print(requestUri);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Example URL output): 🧠 Predict: The Envelope Builder
// ----------------------------------------------------------------------------
// https://api.weatherapi.com/v1/forecast.json?key=FAKE_KEY_123&q=90210&days=3

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The API Ambassador
// ----------------------------------------------------------------------------
// // TODO 1: Create a class named 'Config'.
// // Give it a private constructor: Config._();
// // Add three static const String variables:
// // apiKey = 'FAKE_KEY'
// // host = 'api.weatherapi.com'
// // path = '/v1/forecast.json'
//
// class Config {
//
// }
//
// void main() {
//   print('=== ELITE WEATHER CLI ===');
//
//   // Pretend this ZIP code came safely from the Gatekeeper.
//   String safeZip = '80522';
//   print('[✓] ZIP code accepted: $safeZip');
//
//   print('Building the API request...');
//
//   // TODO 2: Create a Uri variable named 'requestUri'.
//   // Use Uri.https() to build the address.
//   // Pass Config.host, Config.path, and a Map containing:
//   // 'key', 'q', and 'days'.
//
//   // TODO 3: Print the completed requestUri.
//   print('\n[SUCCESS] Ready to send request to:');
//
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
// 1. The Configuration Vault
class ConfigEx2 {
  ConfigEx2._();

  static const String apiKey = 'FAKE_KEY';
  static const String host = 'api.weatherapi.com';
  static const String path = '/v1/forecast.json';
}

void example2_checkYourAnswerSolution() {
  print('=== ELITE WEATHER CLI ===');

  String safeZip = '80522';
  print('[✓] ZIP code accepted: $safeZip');

  print('Building the API request...');

  // 2. Build the request URI
  Uri requestUri = Uri.https(
    ConfigEx2.host,
    ConfigEx2.path,
    {
      'key': ConfigEx2.apiKey,
      'q': safeZip,
      'days': '3',
    },
  );

  // 3. Print the completed URI
  print('\n[SUCCESS] Ready to send request to:');
  print(requestUri);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// String safeZip = '80522';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// String safeZip = 'New York';

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 101: The Ambassador: Designing a REST API Integration');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Envelope Builder ---');
  example1_predictTheEnvelopeBuilder();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example2_checkYourAnswerSolution();
}
