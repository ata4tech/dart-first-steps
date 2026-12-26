// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 104: The Designer: Formatting Weather Data and Multi-Day Forecasts
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 104 - The Designer - Formatting Weather Data and Multi-Day Forecasts.dart"
// ============================================================================

import 'package:intl/intl.dart';

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Finding the Hidden List (Arrays in JSON)
// ----------------------------------------------------------------------------
// // 1. Open the 'forecast' object.
// Map<String, dynamic> forecastRoom =
//     weatherData['forecast'] as Map<String, dynamic>;
//
// // 2. Extract the list of forecast days.
// List<dynamic> dailyForecast =
//     forecastRoom['forecastday'] as List<dynamic>;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Assembly Line (The `for-in` Loop)
// ----------------------------------------------------------------------------
// dailyForecast[0];
// dailyForecast[1];
// dailyForecast[2];

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: The Conveyor Belt
// ----------------------------------------------------------------------------
void example1_recognizeTheConveyorBelt() {
  List<dynamic> simulatedForecast = [
    {'date': '2026-03-30'},
    {'date': '2026-03-31'}
  ];

  // Process every item in the list.
  for (dynamic dayEntry in simulatedForecast) {

    // Each item is a Map, so we convert it into a Map.
    Map<String, dynamic> dayMap =
        dayEntry as Map<String, dynamic>;

    print("Forecast Date: ${dayMap['date']}");
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Date Transformer (`intl` and `DateFormat`)
// ----------------------------------------------------------------------------
// Monday, March 30

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Date Sculptor
// ----------------------------------------------------------------------------
void example2_predictTheDateSculptor() {
  String uglyComputerDate = '2026-10-31';

  // Step 1: Convert the String into a DateTime object.
  DateTime realDate = DateTime.parse(uglyComputerDate);

  // Step 2: Create a date formatting tool.
  // EEEE = Full weekday name (e.g., Saturday)
  // MMMM = Full month name (e.g., October)
  // d    = Day number (e.g., 31)
  DateFormat machine = DateFormat('EEEE, MMMM d');

  // Step 3: Format the date.
  String beautifulDate = machine.format(realDate);

  print(beautifulDate);
}

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write &amp; Modify: The Multi-Day Designer
// ----------------------------------------------------------------------------
// // TODO 1: Import the DateFormat tool from the intl package!
//
//
// void main() {
//   print('=== ELITE WEATHER CLI ===');
//
//   // Simulated data from the JSON Translator!
//   List<dynamic> dailyForecast = [
//     {
//       'date': '2026-03-30',
//       'day': {'maxtemp_f': 77.2, 'mintemp_f': 46.6}
//     },
//     {
//       'date': '2026-03-31',
//       'day': {'maxtemp_f': 57.2, 'mintemp_f': 42.4}
//     }
//   ];
//
//   print('\n--- Multi-Day Forecast ---');
//
//   // TODO 2: Create a for-in loop using 'dynamic dayEntry'
//   // to process every item in 'dailyForecast'!
//   for ( ) {
//
//     // TODO 3: Convert 'dayEntry' into a Map<String, dynamic>
//     // and store it in a variable named 'dayMap'!
//
//
//     // --- DATE FORMATTING ---
//
//     // TODO 4: Parse dayMap['date'] into a DateTime object
//     // named 'rawDate'!
//
//
//     // TODO 5: Create a DateFormat using 'EEEE, MMMM d'
//     // and use it to format 'rawDate' into a String
//     // named 'cleanDate'!
//
//
//     // --- DATA EXTRACTION ---
//
//     // TODO 6: Extract dayMap['day'], convert it into
//     // a Map<String, dynamic>, and store it in 'dayMetrics'!
//
//
//     // TODO 7: Extract 'maxtemp_f' from dayMetrics.
//     // Convert it to double and store it in 'highTemp'!
//
//
//     // TODO 8: Extract 'mintemp_f' from dayMetrics.
//     // Convert it to double and store it in 'lowTemp'!
//
//
//     // --- PRESENTATION ---
//
//     print('\nDate: $cleanDate');
//
//     // TODO 9: Print the high and low temperatures.
//     // Use toStringAsFixed(1) to display one decimal place.
//
//   }
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Check Your Answer!
// ----------------------------------------------------------------------------
void example3_checkYourAnswerSolution() {
  print('=== ELITE WEATHER CLI ===');

  List<dynamic> dailyForecast = [
    {
      'date': '2026-03-30',
      'day': {'maxtemp_f': 77.2, 'mintemp_f': 46.6}
    },
    {
      'date': '2026-03-31',
      'day': {'maxtemp_f': 57.2, 'mintemp_f': 42.4}
    }
  ];

  print('\n--- 3-Day Forecast ---');

  // 2. Process every day in the list.
  for (dynamic dayEntry in dailyForecast) {

    // 3. Convert the current item into a Map.
    Map<String, dynamic> dayMap =
        dayEntry as Map<String, dynamic>;

    // 4 & 5. Convert and format the date.
    DateTime rawDate =
        DateTime.parse(dayMap['date'] as String);

    String cleanDate =
        DateFormat('EEEE, MMMM d').format(rawDate);

    // 6. Extract the day's weather information.
    Map<String, dynamic> dayMetrics =
        dayMap['day'] as Map<String, dynamic>;

    // 7 & 8. Extract the temperatures.
    double highTemp =
        (dayMetrics['maxtemp_f'] as num).toDouble();

    double lowTemp =
        (dayMetrics['mintemp_f'] as num).toDouble();

    // 9. Display the formatted forecast.
    print('\nDate: $cleanDate');
    print('• High Temp : ${highTemp.toStringAsFixed(1)}°F');
    print('• Low Temp  : ${lowTemp.toStringAsFixed(1)}°F');
  }
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// DateFormat('EEEE, MMMM d')

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer!
// ----------------------------------------------------------------------------
// DateFormat('MM/dd/yyyy')

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 104: The Designer: Formatting Weather Data and Multi-Day Forecasts');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: The Conveyor Belt ---');
  example1_recognizeTheConveyorBelt();

  print('\n--- Example 2: 🧠 Predict: The Date Sculptor ---');
  example2_predictTheDateSculptor();

  print('\n--- Exercise Solution: Check Your Answer! ---');
  example3_checkYourAnswerSolution();
}
