// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 105: The Project Manager: Refactoring Code and Separating Responsibilities
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 105 - The Project Manager - Refactoring Code and Separating Responsibilities.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Cluttered Kitchen
// ----------------------------------------------------------------------------
void example1_recognizeTheClutteredKitchen() {
  // Concern 1: Input
  String userName = 'Alex';
  if (userName.isEmpty) print('Error!');

  // Concern 2: Network
  print('Downloading data for $userName...');
  String data = 'Score: 100';

  // Concern 3: Presentation
  print('=== USER REPORT ===');
  print(data);
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Clean Restaurant
// ----------------------------------------------------------------------------
// Worker 1: Gets the user's name
String getUser() {
  return 'Alex';
}

// Worker 2: Downloads the user's data
String downloadData(String user) {
  print('Downloading data for $user...');
  return 'Score: 100';
}

// Worker 3: Displays the report
void printReport(String data) {
  print('=== USER REPORT ===');
  print(data);
}

void example2_predictTheCleanRestaurant() {
  String user = getUser();
  String data = downloadData(user);
  printReport(data);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Creating Multiple Files (`lib` Vs `bin`)
// ----------------------------------------------------------------------------
// import 'package:elite_weather/weather_api.dart';
// import 'package:elite_weather/ui.dart';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Named Parameters (Clear Instructions)
// ----------------------------------------------------------------------------
// callWeatherApi('80522');

// ----------------------------------------------------------------------------
// Example 3: Named Parameters (Clear Instructions)
// ----------------------------------------------------------------------------
// The function requires a ZIP code
Future<String> callWeatherApi({required String zipCode}) async {
  return 'Weather for $zipCode';
}

Future<void> example3_namedParametersClearInstructions() async {
  // The parameter name makes the value clear
  String data = await callWeatherApi(zipCode: '80522');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Grand Refactoring
// ----------------------------------------------------------------------------
// // Import our specialized worker files
// import 'package:elite_weather/ui.dart';
// import 'package:elite_weather/weather_api.dart';
//
// // TODO 1: Make main() asynchronous!
// void main() {
//   print('=== ELITE WEATHER CLI ===');
//
//   // TODO 2: Call getValidZip() and store the result
//   // in a String variable named 'zip'!
//
//
//   print('\nQuerying Weather Server...');
//
//   // TODO 3: Create a try/catch block to handle errors!
//
//
//     // TODO 4: Inside the try block, call callWeatherApi()
//     // using the named parameter 'zipCode: zip'.
//     // Await the result and store it in a
//     // Map<String, dynamic> named 'weatherData'!
//
//
//     // TODO 5: Call printCurrentWeather() and pass
//     // it the 'weatherData'!
//
//
//     // TODO 6: Call printForecastTimeline() and pass
//     // it the 'weatherData'!
//
//
//   // TODO 7: Complete the catch(error) block!
//   // Print: '❌ Connection Failed: $error'
//
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative snippet (auto-excluded from compilation: UNDEFINED_FUNCTION)): Check Your Answer
// ----------------------------------------------------------------------------
// import 'package:elite_weather/ui.dart';
// import 'package:elite_weather/weather_api.dart';
//
// // 1. The Manager
// void main() async {
//   print('=== ELITE WEATHER CLI ===');
//
//   // 2. Get the user's ZIP code
//   String zip = getValidZip();
//
//   print('\nQuerying Weather Server...');
//
//   // 3. Protect the application from errors
//   try {
//     // 4. Request and receive the weather data
//     Map<String, dynamic> weatherData =
//         await callWeatherApi(zipCode: zip);
//
//     // 5 & 6. Display the weather information
//     printCurrentWeather(weatherData);
//     printForecastTimeline(weatherData);
//
//   // 7. Handle any errors
//   } catch (error) {
//     print('❌ Connection Failed: $error');
//   }
// }

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 105: The Project Manager: Refactoring Code and Separating Responsibilities');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Cluttered Kitchen ---');
  example1_recognizeTheClutteredKitchen();

  print('\n--- Example 2: 🧠 Predict: The Clean Restaurant ---');
  example2_predictTheCleanRestaurant();

  print('\n--- Example 3: Named Parameters (Clear Instructions) ---');
  await example3_namedParametersClearInstructions();
}
