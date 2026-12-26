// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 12 — Advanced OOP Concepts in Dart
// Lesson:  Lesson 73: Combining Powers: Using Multiple Mixins Together
// Run:     dart run "Chapter 12 - Advanced OOP Concepts in Dart/Lesson 73 - Combining Powers - Using Multiple Mixins Together.dart"
// ============================================================================

// ----------------------------------------------------------------------------
// Example 1: 👀 Recognize: Combining Three Abilities
// ----------------------------------------------------------------------------
class Animal {
  String name;
  Animal(this.name);
}

// Superpower 1
mixin Walker {
  void move() => print('Walking on land.');
}

// Superpower 2
mixin Swimmer {
  void swim() => print('Gliding through the water.');
}

// Superpower 3
mixin Flyer {
  void fly() => print('Soaring through the clouds.');
}

// The Duck equips all three abilities!
class Duck extends Animal with Walker, Swimmer, Flyer {
  Duck(super.name);
}

void example1_recognizeCombiningThreeAbilities() {
  Duck daffy = Duck('Daffy');

  // Daffy can use all three abilities!
  daffy.move();
  daffy.swim();
  daffy.fly();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Partial syntax snippet (unclosed block)): 👀 Recognize: Combining Three Abilities
// ----------------------------------------------------------------------------
// class Duck extends Animal with Walker, Swimmer, Flyer {

// ----------------------------------------------------------------------------
// Example 2: 🧠 Predict: The Method Clash
// ----------------------------------------------------------------------------
mixin WalkerEx2 {
  void move() => print('Walking forward.');
}

mixin SwimmerEx2 {
  void move() => print('Swimming through water.');
}

// The Turtle equips both mixins!
class Turtle extends Animal with WalkerEx2, SwimmerEx2 {
  Turtle(super.name);
}

void example2_predictTheMethodClash() {
  Turtle shelly = Turtle('Shelly');

  // Which move() method will run?
  shelly.move();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Rule of the Stack: Last One Wins!
// ----------------------------------------------------------------------------
// with Walker, Swimmer, Flyer

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Rule of the Stack: Last One Wins!
// ----------------------------------------------------------------------------
// shelly.move();

// ----------------------------------------------------------------------------
// Example 3: Superpower Teamwork: Using `super`
// ----------------------------------------------------------------------------
mixin WalkerEx3 {
  void move() {
    print('1. Walking on the sand...');
  }
}

// Swimmer requires Walker to be underneath it.
mixin SwimmerEx3 on WalkerEx3 {
  @override
  void move() {
    // First, call the move() method underneath this mixin.
    super.move();

    // Then, perform the Swimmer action.
    print('2. ...and diving into the ocean!');
  }
}

// Walker is applied first, then Swimmer.
class Frog extends Animal with WalkerEx3, SwimmerEx3 {
  Frog(super.name);
}

void example3_superpowerTeamworkUsingSuper() {
  Frog kermit = Frog('Kermit');
  kermit.move();
}

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Keeping Track of Activities: Stateful Mixins
// ----------------------------------------------------------------------------
// mixin ActionLogger {
//   // A private List that stores the activity history.
//   final List<String> _history = [];
//
//   void logAction(String action) {
//     _history.add(action);
//   }
//
//   void printHistory() {
//     print('--- Activity Log ---');
//     for (String action in _history) {
//       print('- $action');
//     }
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Exercise starter template (TODO)): ✍️ Write & Modify: Expanding the Team Management System
// ----------------------------------------------------------------------------
// // 1. The Task Logger
// mixin TaskLogger {
//   final List<String> _history = [];
//
//   void logTask(String task) => _history.add(task);
//
//   void showLog() {
//     print('\n=== PROJECT ACTIVITY LOG ===');
//
//     for (String task in _history) {
//       print(task);
//     }
//   }
// }
//
// // 2. The Development Tasks Mixin
// // TODO 1: Use 'on TaskLogger' to require the TaskLogger mixin.
// mixin DevelopmentTasks {
//   void developFeature() {
//     print('Developing a new application feature...');
//
//     // TODO 2: Call logTask() with:
//     // 'Completed the new feature.'
//   }
// }
//
// // 3. The Code Reviewer Mixin
// // TODO 3: Use 'on TaskLogger' to require the TaskLogger mixin.
// mixin CodeReviewer {
//   void reviewCode() {
//     print('Reviewing the application code...');
//     logTask('Completed the code review.');
//   }
// }
//
// // 4. The Project Assistant
// // TODO 4: Extend TeamMember and equip ProjectAssistant
// // with TaskLogger, DevelopmentTasks, and CodeReviewer.
// class ProjectAssistant {
//   ProjectAssistant(super.name);
//
//   // TODO 5: Override performTask() to call:
//   // developFeature() and reviewCode().
//
//   void completeWorkSession() {
//     print('$name starts a work session!');
//
//     performTask();
//     completeWork(25);
//     showLog();
//   }
// }
//
// void main() {
//   ProjectAssistant alex = ProjectAssistant('Alex');
//   alex.completeWorkSession();
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Check Your Answer
// ----------------------------------------------------------------------------
// mixin DevelopmentTasks on TaskLogger {
//   void developFeature() {
//     print('Developing a new application feature...');
//     logTask('Completed the new feature.');
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Check Your Answer
// ----------------------------------------------------------------------------
// mixin CodeReviewer on TaskLogger {
//   void reviewCode() {
//     print('Reviewing the application code...');
//     logTask('Completed the code review.');
//   }
// }

// ----------------------------------------------------------------------------
// Reference Snippet (Illustrative class/function snippet): Check Your Answer
// ----------------------------------------------------------------------------
// class ProjectAssistant extends TeamMember
//     with TaskLogger, DevelopmentTasks, CodeReviewer {
//
//   ProjectAssistant(super.name);
//
//   @override
//   void performTask() {
//     developFeature();
//     reviewCode();
//   }
//
//   void completeWorkSession() {
//     print('$name starts a work session!');
//
//     performTask();
//     completeWork(25);
//     showLog();
//   }
// }

// ----------------------------------------------------------------------------
// Exercise Solution: Step 1: Run the Program
// ----------------------------------------------------------------------------
// From Lesson 68: The Abstract Team Member
abstract class TeamMember {
  final String name;
  int workload = 100;

  TeamMember(this.name);

  void performTask();

  void completeWork(int amount) {
    workload -= amount;
    print('$name completed $amount work units! Remaining workload: $workload.');
  }
}

// From Lesson 68: The Original Developer Class
class Developer extends TeamMember {
  Developer(super.name);

  @override
  void performTask() {
    print('$name is writing and testing code.');
  }
}

// 1. The Task Logger
mixin TaskLogger {
  final List<String> _history = [];

  void logTask(String task) => _history.add(task);

  void showLog() {
    print('\n=== PROJECT ACTIVITY LOG ===');

    for (String task in _history) {
      print(task);
    }
  }
}

// 2. The Development Tasks Mixin
mixin DevelopmentTasks on TaskLogger {
  void developFeature() {
    print('Developing a new application feature...');
    logTask('Completed the new feature.');
  }
}

// 3. The Code Reviewer Mixin
mixin CodeReviewer on TaskLogger {
  void reviewCode() {
    print('Reviewing the application code...');
    logTask('Completed the code review.');
  }
}

// 4. The Project Assistant
class ProjectAssistant extends TeamMember
    with TaskLogger, DevelopmentTasks, CodeReviewer {

  ProjectAssistant(super.name);

  @override
  void performTask() {
    developFeature();
    reviewCode();
  }

  void completeWorkSession() {
    print('$name starts a work session!');

    performTask();
    completeWork(25);
    showLog();
  }
}

void example4_step1RunTheSolution() {
  ProjectAssistant alex = ProjectAssistant('Alex');
  alex.completeWorkSession();
}

// ----------------------------------------------------------------------------
// Shared Declarations: Step 2: Add Another Team Member
// ----------------------------------------------------------------------------
class CodeWriter extends TeamMember
    with TaskLogger, DevelopmentTasks {

  CodeWriter(super.name);

  @override
  void performTask() {
    developFeature();
  }
}

// ----------------------------------------------------------------------------
// Exercise Solution: Step 2: Add Another Team Member
// ----------------------------------------------------------------------------
void example5_step2AddAnotherSolution() {
  CodeWriter writer = CodeWriter('Jordan');

  writer.performTask();
  writer.completeWork(10);
  writer.showLog();
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 73: Combining Powers: Using Multiple Mixins Together');
  print('============================================================');

  print('\n--- Example 1: 👀 Recognize: Combining Three Abilities ---');
  example1_recognizeCombiningThreeAbilities();

  print('\n--- Example 2: 🧠 Predict: The Method Clash ---');
  example2_predictTheMethodClash();

  print('\n--- Example 3: Superpower Teamwork: Using `super` ---');
  example3_superpowerTeamworkUsingSuper();

  print('\n--- Exercise Solution: Step 1: Run the Program ---');
  example4_step1RunTheSolution();

  print('\n--- Exercise Solution: Step 2: Add Another Team Member ---');
  example5_step2AddAnotherSolution();
}
