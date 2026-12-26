// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 106: Resilient Recovery: Building Error Handling and Application Flow
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 106 - Resilient Recovery - Building Error Handling and Application Flow.dart"
// ============================================================================

import 'dart:io';
import 'package:http/http.dart' as http;

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Specific Safety Net
// ----------------------------------------------------------------------------
Future<void> example1_recognizeTheSpecificSafety() async {
  try {
    print('Launching request...');

    await http.get(
      Uri.https('api.weatherapi.com', '/v1/forecast.json'),
    );

  } on SocketException {
    // Catches network connection errors
    print('🚨 No Internet Connection! Please check your WiFi.');

  } catch (error) {
    // Catches other errors that reach this block
    print('🚨 Unknown Error: $error');
  }
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Train Conductor
// ----------------------------------------------------------------------------
void handleServerReply(int statusCode) {
  // The switch checks the status code
  switch (statusCode) {
    case 200:
      print('Success! Opening the weather data...');

    case 400:
      print('Bad Request: The ZIP code is invalid!');

    case 401:
      print('Unauthorized: Check the API Key!');

    default:
      // Runs when none of the cases match
      print('Unknown Server Error: $statusCode');
  }
}

void example2_predictTheTrainConductor() {
  handleServerReply(401);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Train Conductor
// ----------------------------------------------------------------------------
// ❌ Unauthorized: Check the API Key!

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Building Custom Exceptions
// ----------------------------------------------------------------------------
// // Create a custom exception called ApiException
// class ApiException implements Exception {
//   final int code;
//   final String message;
//
//   ApiException(this.code, this.message);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Building Custom Exceptions
// ----------------------------------------------------------------------------
// throw ApiException(401, 'The API Key is invalid!');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Building Custom Exceptions
// ----------------------------------------------------------------------------
// on ApiException catch (error) {
//   print(error.message);
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Bulletproof Ambassador
// ----------------------------------------------------------------------------
// import 'dart:io';
// import 'package:http/http.dart' as http;
//
// // 1. Our Custom Exception Class
// class ApiException implements Exception {
//   final String message;
//
//   ApiException(this.message);
// }
//
// Future<String> callWeatherApi(String zip) async {
//   Uri testUrl = Uri.https(
//     'jsonplaceholder.typicode.com',
//     '/users/$zip',
//   );
//
//   // TODO 1: Wrap the next steps inside a try block!
//
//
//     // TODO 2: Send the HTTP request using await.
//     // Store the result in an http.Response variable named response!
//
//
//     // --- HTTP ROUTING ---
//
//     // TODO 3: Create a switch statement using response.statusCode!
//
//
//       // TODO 4: Create case 200.
//       // Inside, return response.body!
//
//
//       // TODO 5: Create case 404.
//       // Inside, throw an ApiException with this message:
//       // 'ZIP Code Not Found!'
//
//
//       // TODO 6: Create a default case.
//       // Inside, throw an ApiException with this message:
//       // 'Server Error: ${response.statusCode}'
//
//
//   // TODO 7: Add an on SocketException handler.
//   // Inside, throw an ApiException with this message:
//   // 'No Internet Connection!'
//
// }
//
// void main() async {
//   print('=== ELITE WEATHER CLI ===');
//
//   // Catch custom exceptions from the network function
//   try {
//     String data = await callWeatherApi('1');
//
//     print('✅ Success! Data: $data');
//
//   } on ApiException catch (error) {
//     print('🚨 APP CAUGHT ERROR: ${error.message}');
//   }
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
class ApiException implements Exception {
  final String message;

  ApiException(this.message);
}

Future<String> callWeatherApi(String zip) async {
  Uri testUrl = Uri.https(
    'jsonplaceholder.typicode.com',
    '/users/$zip',
  );

  // 1. The Safety Net
  try {
    // 2. Send the HTTP request
    http.Response response = await http.get(testUrl);

    // 3. The Switchboard
    switch (response.statusCode) {
      case 200:
        return response.body;

      case 404:
        throw ApiException('ZIP Code Not Found!');

      default:
        throw ApiException(
          'Server Error: ${response.statusCode}',
        );
    }

  // 4. Catch Network Errors
  } on SocketException {
    throw ApiException('No Internet Connection!');
  }
}

Future<void> example3_checkYourAnswerSolution() async {
  print('=== ELITE WEATHER CLI ===');

  try {
    String data = await callWeatherApi('1');

    print('✅ Success! Data: $data');

  } on ApiException catch (error) {
    print('🚨 APP CAUGHT ERROR: ${error.message}');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// String data = await callWeatherApi('1');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// String data = await callWeatherApi('9999');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// 🚨 APP CAUGHT ERROR: ZIP Code Not Found!

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// 'jsonplaceholder.typicode.com'

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 106: Resilient Recovery: Building Error Handling and Application Flow');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Specific Safety Net ---');
  await example1_recognizeTheSpecificSafety();

  print('\n--- Example 2: 🧠 Predict: The Train Conductor ---');
  example2_predictTheTrainConductor();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  await example3_checkYourAnswerSolution();
}
