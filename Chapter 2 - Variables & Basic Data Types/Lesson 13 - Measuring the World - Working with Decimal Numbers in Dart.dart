// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 2 — Variables &amp; Basic Data Types
// Lesson:  Lesson 13: Measuring the World: Working with Decimal Numbers in Dart
// Run:     dart run "Chapter 2 - Variables & Basic Data Types/Lesson 13 - Measuring the World - Working with Decimal Numbers in Dart.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Choosing the Right Box
// ----------------------------------------------------------------------------
// int students = 30;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Choosing the Right Box
// ----------------------------------------------------------------------------
// double doorHeight = 2.15;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Building a `double` Variable
// ----------------------------------------------------------------------------
// double price = 49.99;
// double temperature = 23.5;
// double distance = 7.25;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Building a `double` Variable
// ----------------------------------------------------------------------------
// double winterTemp = -10.5;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 💡 The Invisible Decimal
// ----------------------------------------------------------------------------
// double weight = 5;

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 💡 The Invisible Decimal
// ----------------------------------------------------------------------------
// double price = 50.0;

// ----------------------------------------------------------------------------
// Example 1: Changing the Value (Reassignment)
// ----------------------------------------------------------------------------
void example1_changingTheValueReassignment() {
  double temperature = 24.5;
  print('Morning Temp: $temperature');

  // The sun comes out, and the temperature rises!
  temperature = 26.8;
  print('Afternoon Temp: $temperature');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Important Boundary: Type Safety Returns
// ----------------------------------------------------------------------------
// int score = 100;

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): The Important Boundary: Type Safety Returns
// ----------------------------------------------------------------------------
// score = 100.5; // Error!

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The Delivery Dashboard
// ----------------------------------------------------------------------------
void example2_writeModifyTheDelivery() {
  // 1. Set up the starting drone information!
  int pizzasToDeliver = 8;
  int batteryLife = 100;

  double totalWeight = 12.5; // Kilograms
  double flightDistance = 7.25; // Kilometers

  // 2. Display the starting dashboard!
  print('--- DRONE DASHBOARD ---');
  print('Pizzas: $pizzasToDeliver');
  print('Weight: $totalWeight kg');
  print('Distance: $flightDistance km');
  print('Battery: $batteryLife%');

  // 3. The drone completes its first delivery!
  print('\n[UPDATE: Delivery Complete!]');

  pizzasToDeliver = 6;
  totalWeight = 9.25;
  flightDistance = 4.5;
  batteryLife = 85;

  // 4. Display the updated dashboard!
  print('\n--- NEW DRONE STATUS ---');
  print('Pizzas Remaining: $pizzasToDeliver');
  print('Current Weight: $totalWeight kg');
  print('Distance Left: $flightDistance km');
  print('Battery Left: $batteryLife%');
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 13: Measuring the World: Working with Decimal Numbers in Dart');
  print('============================================================');

  print('\n--- Example 1: Changing the Value (Reassignment) ---');
  example1_changingTheValueReassignment();

  print('\n--- Example 2: ✍️ Write & Modify: The Delivery Dashboard ---');
  example2_writeModifyTheDelivery();
}
