// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 103: The Translator: Decoding JSON Responses into Dart Data
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 103 - The Translator - Decoding JSON Responses into Dart Data.dart"
// ============================================================================

import 'dart:convert';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The 6 Building Blocks of JSON
// ----------------------------------------------------------------------------
//      'city': 'Denver'

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The 6 Building Blocks of JSON
// ----------------------------------------------------------------------------
//      'temperature': 68.2

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The 6 Building Blocks of JSON
// ----------------------------------------------------------------------------
//      'is_raining': false

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The 6 Building Blocks of JSON
// ----------------------------------------------------------------------------
//      'snow_depth': null

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The 6 Building Blocks of JSON
// ----------------------------------------------------------------------------
//      'colors': ['red', 'blue']

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The 6 Building Blocks of JSON
// ----------------------------------------------------------------------------
//      'location': {
//        'zip': '80522'
//      }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: EXPECTED_TOKEN)): 👀 Recognize: Unpacking the Box
// ----------------------------------------------------------------------------
// // 1. Import the conversion toolbox
// import 'dart:convert';
//
// void main() {
//   // This is JSON stored as a String
//   String fakeServerReply = '{'name': 'Alice', 'score': 95}';
//
//   // 2. Convert the JSON String into a Dart Map
//   Map<String, dynamic> unpackedData =
//       jsonDecode(fakeServerReply) as Map<String, dynamic>;
//
//   // 3. Access the values using their keys
//   print('Player: ${unpackedData['name']}');
//   print('Score: ${unpackedData['score']}');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Why `Map<String, dynamic>`?
// ----------------------------------------------------------------------------
// Map<String, dynamic>

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional syntax error demonstration (unclosed string)): Navigating the Maze (Nested JSON)
// ----------------------------------------------------------------------------
// {
//   "location": {
//     "name": "Denver"
//   },
//   "current': {
//     "temp_f": 68.2,
//     "wind_mph": 10.5
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Navigating the Maze (Nested JSON)
// ----------------------------------------------------------------------------
// unpackedData['temp_f']

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Navigating the Maze (Nested JSON)
// ----------------------------------------------------------------------------
// // 1. Extract the nested current object
// Map<String, dynamic> currentRoom =
//     unpackedData['current'] as Map<String, dynamic>;
//
// // 2. Extract the temperature
// double temp = (currentRoom['temp_f'] as num).toDouble();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The `num` Trick
// ----------------------------------------------------------------------------
// (currentRoom['temp_f'] as num).toDouble();

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The `num` Trick
// ----------------------------------------------------------------------------
// currentRoom['temp_f'] as double;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The `num` Trick
// ----------------------------------------------------------------------------
// int humidity = (currentRoom['humidity'] as num).toInt();

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): Your Mission
// ----------------------------------------------------------------------------
// // TODO 1: Import the convert toolbox!
// import 'dart:';
//
// void main() {
//   print('=== ELITE WEATHER CLI ===');
//   print('[1] Simulating server response...');
//
//   // The JSON response from the server
//   String serverBody = '''
//   {
//     "location": {
//       "name": "Fort Collins",
//       "region': "Colorado"
//     },
//     "current": {
//       "temp_f": 72.5,
//       '"humidity": 18
//     }
//   }
//   ''';
//
//   // TODO 2: Use jsonDecode() to convert 'serverBody'
//   // Cast the result as Map<String, dynamic>
//   // Store it in a variable named 'weatherData'
//
//
//   // TODO 3: Extract the 'location' object
//   // Cast it as Map<String, dynamic>
//   // Store it in a variable named 'location'
//
//
//   // TODO 4: Extract the 'current' object
//   // Cast it as Map<String, dynamic>
//   // Store it in a variable named 'current'
//
//
//   print('[2] Extracting vital data...');
//
//   // TODO 5: Extract 'name' and 'region' from the location map
//   // Store both values as Strings
//
//
//   // TODO 6: Extract 'temp_f' from the current map
//   // Cast it as num, then convert it to double
//
//
//   // TODO 7: Extract 'humidity' from the current map
//   // Cast it as num, then convert it to int
//
//
//   print('\n=== WEATHER REPORT ===');
//
//   // TODO 8: Print the weather report using your variables
//   // Example: 'City: Fort Collins, Colorado'
//   // Example: 'Temperature: 72.5°F'
//
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
void example1_checkYourAnswerSolution() {
  print('=== ELITE WEATHER CLI ===');
  print('[1] Simulating server response...');

  // The JSON response from the server
  String serverBody = '''
  {
    "location": {
      "name": "Fort Collins",
      "region": "Colorado"
    },
    "current": {
      "temp_f": 72.5,
      "humidity": 18
    }
  }
  ''';
  // 2. Convert the JSON String into a Dart Map
  Map<String, dynamic> weatherData =
      jsonDecode(serverBody) as Map<String, dynamic>;

  // 3 & 4. Extract the nested objects
  Map<String, dynamic> location =
      weatherData['location'] as Map<String, dynamic>;

  Map<String, dynamic> current =
      weatherData['current'] as Map<String, dynamic>;

  print('[2] Extracting vital data...');

  // 5. Extract the location information
  String city = location['name'] as String;
  String region = location['region'] as String;

  // 6 & 7. Extract the weather information
  double temp = (current['temp_f'] as num).toDouble();
  int humidity = (current['humidity'] as num).toInt();

  // 8. Print the weather report
  print('\n=== WEATHER REPORT ===');
  print('City: $city, $region');
  print('Temperature: $temp°F');
  print('Humidity: $humidity%');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
//      'wind_mph': 12.0

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): What You Learned Today
// ----------------------------------------------------------------------------
// 2026-10-31

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 103: The Translator: Decoding JSON Responses into Dart Data');
  print('============================================================');

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example1_checkYourAnswerSolution();
}
