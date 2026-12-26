// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 14 — Async Programming in Dart
// Lesson:  Lesson 91: Asynchronous Programming: Best Practices and Common Pitfalls
// Run:     dart run "Chapter 14 - Async Programming in Dart/Lesson 91 - Asynchronous Programming - Best Practices and Common Pitfalls.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): 👀 Recognize: The Missing `async`
// ----------------------------------------------------------------------------
// // Error! This function uses await without async.
// Future<void> openStore() {
//   print('Opening doors...');
//
//   await Future.delayed(Duration(seconds: 1));
//
//   print('Store is open!');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 👀 Recognize: The Missing `async`
// ----------------------------------------------------------------------------
// Future<void> openStore() async {
//   print('Opening doors...');
//
//   await Future.delayed(Duration(seconds: 1));
//
//   print('Store is open!');
// }

// ----------------------------------------------------------------------------
// Example 1: 🧠 Predict: The Future Instead of the Value
// ----------------------------------------------------------------------------
// This function will eventually return a String.
Future<String> getSecretCode() async {
  await Future.delayed(Duration(seconds: 1));

  return 'Alpha-77';
}

Future<void> example1_predictTheFutureInstead() async {
  // We forgot to use await!
  var myCode = getSecretCode();

  print('The secret code is: $myCode');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Future Instead of the Value
// ----------------------------------------------------------------------------
// The secret code is: Instance of 'Future<String>'

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 🧠 Predict: The Future Instead of the Value
// ----------------------------------------------------------------------------
// String myCode = await getSecretCode();

// ----------------------------------------------------------------------------
// Example 2: ✍️ Write & Modify: The E-Commerce Masterclass
// ----------------------------------------------------------------------------
// --- SIMULATED INTERNET SERVERS ---

Future<String> fetchProductID() async {
  await Future.delayed(Duration(seconds: 1));
  return 'ITEM_99';
}

Future<String> fetchTitle(String id) async {
  await Future.delayed(Duration(seconds: 2));
  return 'Mechanical Keyboard';
}

Future<String> fetchPrice(String id) async {
  await Future.delayed(Duration(seconds: 2));
  return '\$120.00';
}

// This server is broken! It throws an error.
Future<String> fetchImage(String id) async {
  await Future.delayed(Duration(seconds: 2));
  throw Exception('Image Server Offline!');
}

// --- E-COMMERCE CODE ---

// Step 1: Create a helper function that handles errors.
Future<String> safeFetch(
    Future<String> dangerousTask,
    String backupValue,
) async {
  try {
    // Wait for the task and return its result.
    return await dangerousTask;
  } catch (error) {
    // If the task fails, return the backup value.
    print('Warning: $error. Using backup.');
    return backupValue;
  }
}

Future<void> example2_writeModifyTheE() async {
  print('=== LOADING PRODUCT PAGE ===');

  // Phase 1: Get the product ID first.
  // Step 2: Wait for fetchProductID() to finish.
  String currentID = await fetchProductID();

  print('Found Product ID: $currentID');

  // Phase 2: Download independent data together.
  print('Downloading Title, Price, and Image simultaneously...');

  // Step 3: Use Future.wait() to start all three tasks together.
  // Protect the image request using safeFetch().
  List<String> productData = await Future.wait([
    fetchTitle(currentID),
    fetchPrice(currentID),
    safeFetch(
      fetchImage(currentID),
      'assets/missing_image_placeholder.png',
    ),
  ]);

  // Phase 3: Display the product information.
  print('\n=== PAGE READY ===');
  print('Title: ${productData[0]}');
  print('Price: ${productData[1]}');
  print('Image URL: ${productData[2]}');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): How It Works
// ----------------------------------------------------------------------------
// throw Exception('Image Server Offline!');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): How It Works
// ----------------------------------------------------------------------------
// return 'https://image.com/keyboard.png';

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
Future<void> main() async {
  print('============================================================');
  print('Lesson 91: Asynchronous Programming: Best Practices and Common Pitfalls');
  print('============================================================');

  print('\n--- Example 1: 🧠 Predict: The Future Instead of the Value ---');
  await example1_predictTheFutureInstead();

  print('\n--- Example 2: ✍️ Write & Modify: The E-Commerce Masterclass ---');
  await example2_writeModifyTheE();
}
