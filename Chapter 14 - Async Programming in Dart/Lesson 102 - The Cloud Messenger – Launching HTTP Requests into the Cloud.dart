// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 102: The Cloud Messenger: Sending HTTP Requests and Handling Responses
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 102 - The Cloud Messenger – Launching HTTP Requests into the Cloud.dart"
// ============================================================================

import 'package:http/http.dart' as http;

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Library Prefix
// ----------------------------------------------------------------------------
void example1_recognizeTheLibraryPrefix() {
  print('HTTP toolbox is ready to use!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Abbreviated code snippet): 👀 Recognize: The Library Prefix
// ----------------------------------------------------------------------------
// get(...)

// ----------------------------------------------------------------------------
// Reference Snippet (Abbreviated code snippet): 👀 Recognize: The Library Prefix
// ----------------------------------------------------------------------------
// http.get(...)

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Waiting Game
// ----------------------------------------------------------------------------
Future<void> example2_predictTheWaitingGame() async {
  print('1. Preparing the envelope...');

  Uri targetAddress = Uri.https(
    'api.weatherapi.com',
    '/v1/forecast.json',
    {'q': '80522'},
  );

  print('2. Firing the rocket!');

  // Wait for the server to respond
  http.Response serverReply = await http.get(targetAddress);

  print('3. The rocket returned!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Opening the Package (`statusCode` and `body`)
// ----------------------------------------------------------------------------
// // Check the server's response status
// if (serverReply.statusCode == 200) {
//   print('SUCCESS! Opening the package...');
//
//   // The body contains the response data as text
//   print(serverReply.body);
// } else {
//   print('Request failed. Code: ${serverReply.statusCode}');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Complete Network Ambassador
// ----------------------------------------------------------------------------
// // TODO 1: Import the HTTP package with the prefix 'http'
// import 'package:http/http.dart';
//
// void main() async {
//   print('=== NETWORK AMBASSADOR ONLINE ===\n');
//
//   // A test address using a free testing API
//   Uri testUri = Uri.https(
//     'jsonplaceholder.typicode.com',
//     '/users/1',
//   );
//
//   // TODO 2: Start a try block
//
//
//     print('🚀 Launching GET request...');
//
//     // TODO 3: Send the GET request using await
//     // Store the result in a variable named 'response'
//     // Its type must be 'http.Response'
//
//
//     print('🛬 Package received!');
//
//     // TODO 4: Check whether response.statusCode is exactly 200
//
//       print('✅ Success 200! Data:');
//
//       // TODO 5: Print response.body
//
//
//     // TODO 6: Add an else block
//     // Print: ❌ Server Error: [statusCode]
//
//
//   // TODO 7: Add a catch (error) block
//   // Print: 🔌 CRITICAL: No Internet Connection! ($error)
//
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
Future<void> example3_checkYourAnswerSolution() async {
  print('=== NETWORK AMBASSADOR ONLINE ===\n');

  Uri testUri = Uri.https(
    'jsonplaceholder.typicode.com',
    '/users/1',
  );

  // 2. Prepare the safety net
  try {
    print('🚀 Launching GET request...');

    // 3. Send the request and wait for the response
    http.Response response = await http.get(testUri);

    print('🛬 Package received!');

    // 4. Check the response status
    if (response.statusCode == 200) {
      print('✅ Success 200! Data:');

      // 5. Display the response body
      print(response.body);
    } else {
      // 6. Handle an unsuccessful response
      print('❌ Server Error: ${response.statusCode}');
    }

  // 7. Handle errors during the request
  } catch (error) {
    print('🔌 CRITICAL: No Internet Connection! ($error)');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// '/users/1',

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// '/users/999999',

// ----------------------------------------------------------------------------
// Reference Snippet (Error demonstration snippet): Step 2: Modify It
// ----------------------------------------------------------------------------
// ❌ Server Error: 404

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 102: The Cloud Messenger: Sending HTTP Requests and Handling Responses');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Library Prefix ---');
  example1_recognizeTheLibraryPrefix();

  print('\n--- Example 2: 🧠 Predict: The Waiting Game ---');
  await example2_predictTheWaitingGame();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  await example3_checkYourAnswerSolution();
}
