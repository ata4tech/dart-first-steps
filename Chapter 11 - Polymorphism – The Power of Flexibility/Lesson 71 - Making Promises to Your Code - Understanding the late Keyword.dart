// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 11 — Polymorphism: The Power of Flexibility
// Lesson:  Lesson 71: Making Promises to Your Code: Understanding the `late` Keyword
// Run:     dart run "Chapter 11 - Polymorphism – The Power of Flexibility/Lesson 71 - Making Promises to Your Code - Understanding the late Keyword.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 1. Give It a Default Value
// ----------------------------------------------------------------------------
// class SpaceShip {
//   String name = 'Explorer';
//   int dockingBay = 0;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 2. Allow the Value to Be `null`
// ----------------------------------------------------------------------------
// class SpaceShip {
//   String name = 'Explorer';
//   int? dockingBay;
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): 2. Allow the Value to Be `null`
// ----------------------------------------------------------------------------
// if (dockingBay != null) {
//   print('Docking Bay: $dockingBay');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): 3. Promise to Provide the Value Later with `late`
// ----------------------------------------------------------------------------
// class SpaceShip {
//   String name;
//   late int dockingBay;
//   SpaceShip(this.name);
// }

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Keeping the Promise
// ----------------------------------------------------------------------------
class SpaceShip {
  String name;
  late int dockingBay;
  SpaceShip(this.name);

  void dockShip(int bayNumber) {
    // Fulfill the promise by assigning a value
    dockingBay = bayNumber;
    print('$name safely arrived at Bay $dockingBay.');
  }
}

void example1_recognizeKeepingThePromise() {
  SpaceShip falcon = SpaceShip('Falcon');

  // The space station finishes loading...
  // The ship receives its docking assignment...
  falcon.dockShip(42);
}

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: What Happens When You Break the Promise?
// ----------------------------------------------------------------------------
class Employee {
  String name = 'Alex';
  late String assignedTask;
}

void example2_predictWhatHappensWhen() {
  Employee employee = Employee();

  // Try to print the task before assigning a value
  print('Assigned task: ${employee.assignedTask}');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Intentional error demonstration): Locking the Box: `late final`
// ----------------------------------------------------------------------------
// class Employee {
//   String name;
//
//   // Assign later, but only once!
//   late final String assignedProject;
//
//   Employee(this.name);
//
//   void receiveAssignment(String project) {
//     assignedProject = project;
//     print('Assignment received. Project: $assignedProject');
//   }
// }
//
// void main() {
//   Employee employee = Employee('Alex');
//   employee.receiveAssignment('Website Redesign'); // Works!
//
//   // Error! assignedProject has already been assigned.
//   // employee.receiveAssignment('Mobile App');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Lazy Robot: Lazy Initialization
// ----------------------------------------------------------------------------
// String _bakeGiantCake() {
//   print('Baking a giant cake...');
//   return 'A delicious 10-layer cake';
// }
//
// class RobotChef {
//   // This function runs when the robot is created
//   String massiveCake = _bakeGiantCake();
// }

// ----------------------------------------------------------------------------
// Example 3: The Lazy Robot: Lazy Initialization
// ----------------------------------------------------------------------------
class RobotChef {
  // The cake is prepared only when someone first requests it
  late final String massiveCake = _bakeGiantCake();
}

String _bakeGiantCake() {
  print('Baking a giant cake...');
  return 'A delicious 10-layer cake';
}

void example3_theLazyRobotLazy() {
  print('1. Turning on the robot...');
  RobotChef chef = RobotChef();

  print('2. Robot is awake. Doing other things...');
  // The cake is prepared when this property is accessed
  print('3. Hey chef, give me the ${chef.massiveCake}!');
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): The Trap of the Lazy Shopping Cart
// ----------------------------------------------------------------------------
// class ShoppingCart {
//   List<double> items = [];
//
//   // This total is calculated only once!
//   // .fold() adds all prices in items, starting from 0.0
//   late double total = items.fold(0.0, (sum, price) => sum + price);
//
//   void addItem(double price) {
//     items.add(price);
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: The Smart Device
// ----------------------------------------------------------------------------
// class SmartDevice {
//   final String name;
//
//   // TODO 1: Create a late variable for displayColor.
//   // It should be allowed to change later.
//
//   // TODO 2: Create a late final variable for serialNumber.
//   // It should only be assigned once.
//
//   SmartDevice(this.name);
//
//   // TODO 3: Assign the given color to displayColor.
//   void setDisplayColor(String color) {
//     print("$name's display is now $displayColor!");
//   }
//
//   // TODO 4: Assign the given ID to serialNumber.
//   void registerDevice(String id) {
//     print('$name is officially registered with ID: $serialNumber.');
//   }
// }
//
// void main() {
//   print('=== DEVICE REGISTRATION ===');
//   SmartDevice device = SmartDevice('Smart Display');
//
//   // TODO 5: Set the display color to 'Neon Green'.
//
//   // TODO 6: Register the device with ID 'DEV-999'.
//
//   // Uncomment the line below to test whether serialNumber can change.
//   // device.registerDevice('DEV-000');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// late String displayColor;
// late final String serialNumber;

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Check Your Answer
// ----------------------------------------------------------------------------
// void setDisplayColor(String color) {
//   displayColor = color;
//   print("$name's display is now $displayColor!");
// }
//
// void registerDevice(String id) {
//   serialNumber = id;
//   print('$name is officially registered with ID: $serialNumber.');
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Check Your Answer
// ----------------------------------------------------------------------------
// device.setDisplayColor('Neon Green');
// device.registerDevice('DEV-999');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Test Your Changes
// ----------------------------------------------------------------------------
// device.setDisplayColor('Crimson Red');

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Test Your Changes
// ----------------------------------------------------------------------------
// device.registerDevice('DEV-000');

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 71: Making Promises to Your Code: Understanding the `late` Keyword');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Keeping the Promise ---');
  example1_recognizeKeepingThePromise();

  print('\n--- Example 2: 🧠 Predict: What Happens When You Break the Promise? ---');
  example2_predictWhatHappensWhen();

  print('\n--- Example 3: The Lazy Robot: Lazy Initialization ---');
  example3_theLazyRobotLazy();
}
