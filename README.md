# Dart First Steps — Official Companion Source Code

[![Dart SDK](https://img.shields.io/badge/Dart-3.0%2B-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Official companion source code repository for ***Dart First Steps*** by **Mohammed Abdelmoniem**.

Every runnable code example and exercise solution from the book is organized by chapter and lesson, ready to open in VS Code and execute with a single `dart run` command.

---

## Prerequisites

- **Dart SDK** version `3.0.0` or later (`dart --version`)
- **Visual Studio Code** with the official **Dart** extension (or any Dart-enabled IDE)

---

## Quick Start

```bash
# 1. Clone this repository
git clone https://github.com/ata4tech/dart-first-steps.git
cd dart-first-steps

# 2. Install shared package dependencies (used in Chapters 6 & 14)
dart pub get

# 3. Run any lesson file
dart run "Chapter 1/Lesson 3 - Your First Dart Program.dart"
```

---

## How Each Lesson File Is Organized

To make every lesson easy to explore without creating dozens of tiny files:

- **Runnable Examples as Functions:** Complete examples and **Write & Modify** exercise solutions in a lesson are structured into clearly named functions (`example1_...()`, `example2_...()`, etc.) and invoked sequentially by `main()`.
- **Commented Snippets & Exercise Starters:** Short single-line syntax illustrations, terminal commands, intentional error demonstrations, and blank `// TODO` starter templates are preserved cleanly as comments in context so every `.dart` file compiles and runs cleanly out of the box.
- **Zero Analyzer Errors:** All files in this repository are checked against `dart analyze` and `analysis_options.yaml`.

> **Note on Chapters 1 & 14 Introductory Lessons:** Conceptual lessons with no standalone Dart code (`Lesson 1`, `Lesson 2`, and the pseudocode planning lesson `Lesson 99`) are intentionally omitted from the code folders.

---

## Interactive Prompts & Network Lessons

- Interactive console lessons in **Chapters 4, 14, and 15** use `stdin.readLineSync()`—type directly into your terminal when prompted.
- Lessons in **Chapter 14** that demonstrate `http` requests use sample/placeholder API keys (`FAKE_KEY`); replace the placeholder key with your own API key if testing against a live weather API.

---

## Complete Table of Contents

### Chapter 1: Getting Started

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 3: Writing Your First Dart Program** | 2 | [`Lesson 3 - Writing Your First Dart Program.dart`](Chapter%201%20-%20Getting%20Started/Lesson%203%20-%20Writing%20Your%20First%20Dart%20Program.dart) |

### Chapter 2: Variables &amp; Basic Data Types

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 5: Memory Boxes: Understanding Variables in Dart** | 4 | [`Lesson 5 - Memory Boxes (Understanding Variables in Dart).dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%205%20-%20Memory%20Boxes%20%28Understanding%20Variables%20in%20Dart%29.dart) |
| **Lesson 6: Understanding Type Inference** | 1 | [`Lesson 6 - Understanding Type Inference.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%206%20-%20Understanding%20Type%20Inference.dart) |
| **Lesson 7: Locking the Box: Understanding `const` and `final`** | 1 | [`Lesson 7 - Locking the Box - Understanding const and final.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%207%20-%20Locking%20the%20Box%20-%20Understanding%20const%20and%20final.dart) |
| **Lesson 8: The Empty Box: Understanding `null` and Non-Nullable Variables** | 2 | [`Lesson 8 - The Empty Box - Understanding null and Non-Nullable Variables.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%208%20-%20The%20Empty%20Box%20-%20Understanding%20null%20and%20Non-Nullable%20Variables.dart) |
| **Lesson 9: The Code Detective: Finding and Fixing Common Dart Errors** | 2 | [`Lesson 9 - The Code Detective - Finding and Fixing Common Dart Errors.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%209%20-%20The%20Code%20Detective%20-%20Finding%20and%20Fixing%20Common%20Dart%20Errors.dart) |
| **Lesson 10: The Shape of Data: Understanding Data Types in Dart** | 1 | [`Lesson 10 - The Shape of Data - Understanding Data Types in Dart.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%2010%20-%20The%20Shape%20of%20Data%20-%20Understanding%20Data%20Types%20in%20Dart.dart) |
| **Lesson 11: The Messenger: Working with Strings in Dart** | 4 | [`Lesson 11 - The Messenger - Working with Strings in Dart.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%2011%20-%20The%20Messenger%20-%20Working%20with%20Strings%20in%20Dart.dart) |
| **Lesson 12: Counting Apples: Working with Integers in Dart** | 3 | [`Lesson 12 - Counting Apples - Working with Integers in Dart.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%2012%20-%20Counting%20Apples%20-%20Working%20with%20Integers%20in%20Dart.dart) |
| **Lesson 13: Measuring the World: Working with Decimal Numbers in Dart** | 2 | [`Lesson 13 - Measuring the World - Working with Decimal Numbers in Dart.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%2013%20-%20Measuring%20the%20World%20-%20Working%20with%20Decimal%20Numbers%20in%20Dart.dart) |
| **Lesson 14: Math and Logic: Understanding Operators and Expressions** | 8 | [`Lesson 14 - Math and Logic - Understanding Operators and Expressions.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%2014%20-%20Math%20and%20Logic%20-%20Understanding%20Operators%20and%20Expressions.dart) |
| **Lesson 15: The Digital Switch: Understanding Boolean Values** | 3 | [`Lesson 15 - The Digital Switch Understanding Boolean Values.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%2015%20-%20The%20Digital%20Switch%20Understanding%20Boolean%20Values.dart) |
| **Lesson 16: Unlocking the Box: Accessing Properties and Methods with the Dot Operator** | 2 | [`Lesson 16 - Unlocking the Box - Accessing Properties and Methods with the Dot Operator.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%2016%20-%20Unlocking%20the%20Box%20-%20Accessing%20Properties%20and%20Methods%20with%20the%20Dot%20Operator.dart) |
| **Lesson 17: The Shape-Shifters: Understanding `num` and `dynamic`** | 4 | [`Lesson 17 - The Shape-Shifters - Understanding num and dynamic.dart`](Chapter%202%20-%20Variables%20%26%20Basic%20Data%20Types/Lesson%2017%20-%20The%20Shape-Shifters%20-%20Understanding%20num%20and%20dynamic.dart) |

### Chapter 3: Control Flow: Making Decisions

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 18: The Brain of Your Code: Understanding Control Flow** | 1 | [`Lesson 18 - The Brains of Your Code - Understanding Control Structures.dart`](Chapter%203%20-%20Control%20Flow%20-%20Making%20Decisions/Lesson%2018%20-%20The%20Brains%20of%20Your%20Code%20-%20Understanding%20Control%20Structures.dart) |
| **Lesson 19: The Digital Gatekeeper: Making Decisions with `if`** | 2 | [`Lesson 19 - The Digital Gatekeeper - Making Decisions with if.dart`](Chapter%203%20-%20Control%20Flow%20-%20Making%20Decisions/Lesson%2019%20-%20The%20Digital%20Gatekeeper%20-%20Making%20Decisions%20with%20if.dart) |
| **Lesson 20: The Backup Plan: Understanding the `if-else` Statement** | 3 | [`Lesson 20 - The Backup Plan  - Understanding the if-else Statement.dart`](Chapter%203%20-%20Control%20Flow%20-%20Making%20Decisions/Lesson%2020%20-%20The%20Backup%20Plan%20%20-%20Understanding%20the%20if-else%20Statement.dart) |
| **Lesson 21: The Secret Codes of Logic: Combining Conditions and Logical Operators** | 4 | [`Lesson 21 - The Secret Codes of Logic (Making Smart, Complex Decisions).dart`](Chapter%203%20-%20Control%20Flow%20-%20Making%20Decisions/Lesson%2021%20-%20The%20Secret%20Codes%20of%20Logic%20%28Making%20Smart%2C%20Complex%20Decisions%29.dart) |
| **Lesson 22: The Master Checklist: Making Multiple Decisions with `else if`** | 4 | [`Lesson 22 - The Master Checklist - Making Multiple Decisions with else if.dart`](Chapter%203%20-%20Control%20Flow%20-%20Making%20Decisions/Lesson%2022%20-%20The%20Master%20Checklist%20-%20Making%20Multiple%20Decisions%20with%20else%20if.dart) |
| **Lesson 23: The Vault's Inner Doors: Understanding Nested Conditional Statements** | 4 | [`Lesson 23 - The Vault's Inner Doors - Understanding Nested Conditional Statements.dart`](Chapter%203%20-%20Control%20Flow%20-%20Making%20Decisions/Lesson%2023%20-%20The%20Vault%27s%20Inner%20Doors%20-%20Understanding%20Nested%20Conditional%20Statements.dart) |
| **Lesson 24: The Vending Machine: Building Menus with the `switch` Statement** | 3 | [`Lesson 24 - The Vending Machine - Building Menus with the switch Statement.dart`](Chapter%203%20-%20Control%20Flow%20-%20Making%20Decisions/Lesson%2024%20-%20The%20Vending%20Machine%20-%20Building%20Menus%20with%20the%20switch%20Statement.dart) |

### Chapter 4: Control Flow: Loops

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 25: Super Stamina: Understanding Loops and Repetition** | 1 | [`Lesson 25 - Super Stamina - Understanding Loops and Repetition.dart`](Chapter%204%20-%20Control%20Flow%20-%20Loops/Lesson%2025%20-%20Super%20Stamina%20-%20Understanding%20Loops%20and%20Repetition.dart) |
| **Lesson 26: Mastering the `for` Loop: Repeating Tasks with Precision** | 6 | [`Lesson 26 - Mastering the for Loop - Repeating Tasks with Precision.dart`](Chapter%204%20-%20Control%20Flow%20-%20Loops/Lesson%2026%20-%20Mastering%20the%20for%20Loop%20-%20Repeating%20Tasks%20with%20Precision.dart) |
| **Lesson 27: The Waiting Game: Understanding the `while` Loop** | 5 | [`Lesson 27 - The Waiting Game - Understanding the while Loop.dart`](Chapter%204%20-%20Control%20Flow%20-%20Loops/Lesson%2027%20-%20The%20Waiting%20Game%20-%20Understanding%20the%20while%20Loop.dart) |
| **Lesson 28: Act First, Ask Questions Later: Understanding the `do-while` Loop** | 4 | [`Lesson 28 - Act First, Ask Questions Later - Understanding the do-while Loop.dart`](Chapter%204%20-%20Control%20Flow%20-%20Loops/Lesson%2028%20-%20Act%20First%2C%20Ask%20Questions%20Later%20-%20Understanding%20the%20do-while%20Loop.dart) |
| **Lesson 29: The Conveyor Belt: Iterating Through Collections with `for-in`** | 3 | [`Lesson 29 - The Conveyor Belt - Iterating Through Collections with for-in.dart`](Chapter%204%20-%20Control%20Flow%20-%20Loops/Lesson%2029%20-%20The%20Conveyor%20Belt%20-%20Iterating%20Through%20Collections%20with%20for-in.dart) |
| **Lesson 30: The Robot Assistant: Exploring the `forEach` Method** | 3 | [`Lesson 30 - The Robot Assistant - Exploring the forEach Method.dart`](Chapter%204%20-%20Control%20Flow%20-%20Loops/Lesson%2030%20-%20The%20Robot%20Assistant%20-%20Exploring%20the%20forEach%20Method.dart) |

### Chapter 5: Functions

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 31: The Super Shortcut: Understanding the Fundamentals of Functions** | 3 | [`Lesson 31 - The Super Shortcut - Understanding the Fundamentals of Functions.dart`](Chapter%205%20-%20Functions/Lesson%2031%20-%20The%20Super%20Shortcut%20-%20Understanding%20the%20Fundamentals%20of%20Functions.dart) |
| **Lesson 32: Getting Results Back: Understanding Return Values** | 3 | [`Lesson 32 - Getting Results Back - Understanding Return Values.dart`](Chapter%205%20-%20Functions/Lesson%2032%20-%20Getting%20Results%20Back%20-%20Understanding%20Return%20Values.dart) |
| **Lesson 33: Passing Data into Functions: Understanding Parameters and Arguments** | 2 | [`Lesson 33 - Passing Data into Functions - Understanding Parameters and Arguments.dart`](Chapter%205%20-%20Functions/Lesson%2033%20-%20Passing%20Data%20into%20Functions%20-%20Understanding%20Parameters%20and%20Arguments.dart) |
| **Lesson 34: Default Settings: Working with Optional Parameters** | 3 | [`Lesson 34 - Default Settings - Working with Optional Parameters.dart`](Chapter%205%20-%20Functions/Lesson%2034%20-%20Default%20Settings%20-%20Working%20with%20Optional%20Parameters.dart) |
| **Lesson 35: Breaking the Sequence: Working with Named Parameters** | 2 | [`Lesson 35 - Breaking the Sequence - Working with Named Parameters.dart`](Chapter%205%20-%20Functions/Lesson%2035%20-%20Breaking%20the%20Sequence%20-%20Working%20with%20Named%20Parameters.dart) |

### Chapter 6: Null Safety: Scope and Collections

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 36: Your Code's Workspaces: Understanding Variable Scope** | 7 | [`Lesson 36 - Your Code's Workspaces - Understanding Variable Scope.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2036%20-%20Your%20Code%27s%20Workspaces%20-%20Understanding%20Variable%20Scope.dart) |
| **Lesson 37: Handling Missing Values: Deep Dive into Null Safety** | 7 | [`Lesson 37 - Handling Missing Values - Deep Dive into Null Safety.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2037%20-%20Handling%20Missing%20Values%20-%20Deep%20Dive%20into%20Null%20Safety.dart) |
| **Lesson 38: Building Crash-Resistant Apps: Practical Null Safety Patterns** | 4 | [`Lesson 38 - Building Crash-Resistant Apps - Practical Null Safety Patterns.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2038%20-%20Building%20Crash-Resistant%20Apps%20-%20Practical%20Null%20Safety%20Patterns.dart) |
| **Lesson 39: The Adventure Backpack: Discovering Collections in Dart** | 1 | [`Lesson 39 - The Adventure Backpack - Discovering Collections in Dart.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2039%20-%20The%20Adventure%20Backpack%20-%20Discovering%20Collections%20in%20Dart.dart) |
| **Lesson 40: The Organized Data Train: Creating Your First List** | 2 | [`Lesson 40 - The Organized Data Train - Creating Your First List.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2040%20-%20The%20Organized%20Data%20Train%20-%20Creating%20Your%20First%20List.dart) |
| **Lesson 41: Working with Lists: Accessing, Modifying, Adding, and Inserting Elements** | 7 | [`Lesson 41 - Working with Lists - Accessing, Modifying, Adding, and Inserting Elements.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2041%20-%20Working%20with%20Lists%20-%20Accessing%2C%20Modifying%2C%20Adding%2C%20and%20Inserting%20Elements.dart) |
| **Lesson 42: The Ultimate Data Scanner: Combining Lists and Loops** | 5 | [`Lesson 42 - The Ultimate Data Scanner - Combining Lists and Loops.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2042%20-%20The%20Ultimate%20Data%20Scanner%20-%20Combining%20Lists%20and%20Loops.dart) |
| **Lesson 43: The VIP Guest List: Understanding Sets and Unique Values** | 6 | [`Lesson 43 - The VIP Guest List - Understanding Sets and Unique Values.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2043%20-%20The%20VIP%20Guest%20List%20-%20Understanding%20Sets%20and%20Unique%20Values.dart) |
| **Lesson 44: The Ultimate Data Dictionary: Understanding Maps** | 6 | [`Lesson 44 - The Ultimate Data Dictionary - Understanding Maps.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2044%20-%20The%20Ultimate%20Data%20Dictionary%20-%20Understanding%20Maps.dart) |
| **Lesson 45: The Dynamic Database: Adding, Updating, and Managing Map Entries** | 7 | [`Lesson 45 - The Dynamic Database - Adding, Updating, and Managing Map Entries.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2045%20-%20The%20Dynamic%20Database%20-%20Adding%2C%20Updating%2C%20and%20Managing%20Map%20Entries.dart) |
| **Lesson 46: The Twin Check: Understanding Collection Equality and Identity** | 6 | [`Lesson 46 - The Twin Check - Understanding Collection Equality and Identity.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2046%20-%20The%20Twin%20Check%20-%20Understanding%20Collection%20Equality%20and%20Identity.dart) |
| **Lesson 47: Beyond the Basics: Advanced Collection Comparisons** | 11 | [`Lesson 47 - Beyond the Basics - Advanced Collection Comparisons.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2047%20-%20Beyond%20the%20Basics%20-%20Advanced%20Collection%20Comparisons.dart) |
| **Lesson 48: Surviving the Wild: Advanced Null Safety Techniques** | 5 | [`Lesson 48 - Surviving the Wild - Advanced Null Safety Techniques.dart`](Chapter%206%20-%20Null%20Safety%2C%20Scope%20and%20Collections/Lesson%2048%20-%20Surviving%20the%20Wild%20-%20Advanced%20Null%20Safety%20Techniques.dart) |

### Chapter 7: Exceptions

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 49: The Bug Hunter's Guide: Understanding Errors and Exceptions** | 3 | [`Lesson 49 - The Bug Hunter's Guide - Understanding Errors and Exceptions.dart`](Chapter%207%20-%20Exceptions/Lesson%2049%20-%20The%20Bug%20Hunter%27s%20Guide%20-%20Understanding%20Errors%20and%20Exceptions.dart) |
| **Lesson 50: Building Safety Nets: Catching and Handling Runtime Exceptions** | 5 | [`Lesson 50 - Building Safety Nets - Catching and Handling Runtime Exceptions.dart`](Chapter%207%20-%20Exceptions/Lesson%2050%20-%20Building%20Safety%20Nets%20-%20Catching%20and%20Handling%20Runtime%20Exceptions.dart) |
| **Lesson 51: Targeted Error Catching: Handling Specific Exceptions** | 7 | [`Lesson 51 - Targeted Error Catching - Handling Specific Exceptions.dart`](Chapter%207%20-%20Exceptions/Lesson%2051%20-%20Targeted%20Error%20Catching%20-%20Handling%20Specific%20Exceptions.dart) |
| **Lesson 52: The Ultimate Cleanup Crew: Understanding the `finally` Block** | 4 | [`Lesson 52 - The Ultimate Cleanup Crew - Understanding the finally Block.dart`](Chapter%207%20-%20Exceptions/Lesson%2052%20-%20The%20Ultimate%20Cleanup%20Crew%20-%20Understanding%20the%20finally%20Block.dart) |

### Chapter 8: OOP Fundamentals

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 53: Building Digital Blueprints: An Introduction to Object-Oriented Programming** | 5 | [`Lesson 53 - Building Digital Blueprints - An Introduction to Object-Oriented Programming.dart`](Chapter%208%20-%20OOP%20Fundamentals/Lesson%2053%20-%20Building%20Digital%20Blueprints%20-%20An%20Introduction%20to%20Object-Oriented%20Programming.dart) |
| **Lesson 54: Upgrading Methods: Working with Parameters and Return Values** | 6 | [`Lesson 54 - Upgrading Methods - Working with Parameters and Return Values.dart`](Chapter%208%20-%20OOP%20Fundamentals/Lesson%2054%20-%20Upgrading%20Methods%20-%20Working%20with%20Parameters%20and%20Return%20Values.dart) |
| **Lesson 55: Built-In Settings: Understanding Default Property Values** | 3 | [`Lesson 55 - Built-In Settings - Understanding Default Property Values.dart`](Chapter%208%20-%20OOP%20Fundamentals/Lesson%2055%20-%20Built-In%20Settings%20-%20Understanding%20Default%20Property%20Values.dart) |
| **Lesson 56: Building Objects the Smart Way: An Introduction to Constructors** | 7 | [`Lesson 56 - Building Objects the Smart Way - An Introduction to Constructors.dart`](Chapter%208%20-%20OOP%20Fundamentals/Lesson%2056%20-%20Building%20Objects%20the%20Smart%20Way%20-%20An%20Introduction%20to%20Constructors.dart) |
| **Lesson 57: The Memory Parking Lot: Understanding Object Identity and Independence** | 3 | [`Lesson 57 - The Memory Parking Lot - Understanding Object Identity and Independence.dart`](Chapter%208%20-%20OOP%20Fundamentals/Lesson%2057%20-%20The%20Memory%20Parking%20Lot%20-%20Understanding%20Object%20Identity%20and%20Independence.dart) |
| **Lesson 58: Guarding Your Objects: Data Protection and Method Chaining** | 2 | [`Lesson 58 - Guarding Your Objects - Data Protection and Method Chaining.dart`](Chapter%208%20-%20OOP%20Fundamentals/Lesson%2058%20-%20Guarding%20Your%20Objects%20-%20Data%20Protection%20and%20Method%20Chaining.dart) |

### Chapter 9: Encapsulation: Protecting Data in Dart

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 59: The High-Speed Code Chute: Understanding Arrow Functions** | 1 | [`Lesson 59 - The High-Speed Code Chute - Understanding Arrow Functions.dart`](Chapter%209-%20Encapsulation%20%E2%80%93%20Protecting%20Data%20in%20Dart/Lesson%2059%20-%20The%20High-Speed%20Code%20Chute%20-%20Understanding%20Arrow%20Functions.dart) |
| **Lesson 60: The Sealed Capsule: Understanding Encapsulation** | 2 | [`Lesson 60 - The Sealed Capsule - Understanding Encapsulation.dart`](Chapter%209-%20Encapsulation%20%E2%80%93%20Protecting%20Data%20in%20Dart/Lesson%2060%20-%20The%20Sealed%20Capsule%20-%20Understanding%20Encapsulation.dart) |
| **Lesson 61: Advanced Setters: Validating Data and Managing Object State** | 4 | [`Lesson 61 - Advanced Setters - Validating Data and Managing Object State.dart`](Chapter%209-%20Encapsulation%20%E2%80%93%20Protecting%20Data%20in%20Dart/Lesson%2061%20-%20Advanced%20Setters%20-%20Validating%20Data%20and%20Managing%20Object%20State.dart) |
| **Lesson 62: The Bulletproof Glass Window: Understanding Getters** | 3 | [`Lesson 62 - The Bulletproof Glass Window - Understanding Getters.dart`](Chapter%209-%20Encapsulation%20%E2%80%93%20Protecting%20Data%20in%20Dart/Lesson%2062%20-%20The%20Bulletproof%20Glass%20Window%20-%20Understanding%20Getters.dart) |
| **Lesson 63: The Constructor Shortcut: Creating Objects with Initializing Formal Parameters** | 2 | [`Lesson 63 - The Constructor Shortcut - Creating Objects with Initializing Formal Parameters.dart`](Chapter%209-%20Encapsulation%20%E2%80%93%20Protecting%20Data%20in%20Dart/Lesson%2063%20-%20The%20Constructor%20Shortcut%20-%20Creating%20Objects%20with%20Initializing%20Formal%20Parameters.dart) |

### Chapter 10: Inheritance: Sharing and Extending Code

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 64: The Class Family Tree: Understanding Inheritance** | 6 | [`Lesson 64 - The Class Family Tree - Understanding Inheritance.dart`](Chapter%2010%20-%20Inheritance%20%E2%80%93%20Sharing%20and%20Extending%20Code/Lesson%2064%20-%20The%20Class%20Family%20Tree%20-%20Understanding%20Inheritance.dart) |
| **Lesson 65: The Assembly Line: Understanding Super Constructors** | 3 | [`Lesson 65 - The Assembly Line - Understanding Super Constructors.dart`](Chapter%2010%20-%20Inheritance%20%E2%80%93%20Sharing%20and%20Extending%20Code/Lesson%2065%20-%20The%20Assembly%20Line%20-%20Understanding%20Super%20Constructors.dart) |
| **Lesson 66: Customizing Family Traits: Understanding Method Overriding** | 4 | [`Lesson 66 - Customizing Family Traits - Understanding Method Overriding.dart`](Chapter%2010%20-%20Inheritance%20%E2%80%93%20Sharing%20and%20Extending%20Code/Lesson%2066%20-%20Customizing%20Family%20Traits%20-%20Understanding%20Method%20Overriding.dart) |

### Chapter 11: Polymorphism: The Power of Flexibility

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 67: The Universal Remote: Understanding Polymorphism** | 5 | [`Lesson 67 - The Universal Remote - Understanding Polymorphism.dart`](Chapter%2011%20-%20Polymorphism%20%E2%80%93%20The%20Power%20of%20Flexibility/Lesson%2067%20-%20The%20Universal%20Remote%20-%20Understanding%20Polymorphism.dart) |
| **Lesson 68: The Incomplete Template: Understanding Abstract Classes** | 2 | [`Lesson 68 - The Incomplete Template - Understanding Abstract Classes.dart`](Chapter%2011%20-%20Polymorphism%20%E2%80%93%20The%20Power%20of%20Flexibility/Lesson%2068%20-%20The%20Incomplete%20Template%20-%20Understanding%20Abstract%20Classes.dart) |
| **Lesson 69: The Strict Rulebook: Understanding Interfaces in Dart** | 2 | [`Lesson 69 - The Strict Rulebook - Understanding Interfaces in Dart.dart`](Chapter%2011%20-%20Polymorphism%20%E2%80%93%20The%20Power%20of%20Flexibility/Lesson%2069%20-%20The%20Strict%20Rulebook%20-%20Understanding%20Interfaces%20in%20Dart.dart) |
| **Lesson 70: Specialized Builders: Understanding Named Constructors** | 3 | [`Lesson 70 - Specialized Builders - Understanding Named Constructors.dart`](Chapter%2011%20-%20Polymorphism%20%E2%80%93%20The%20Power%20of%20Flexibility/Lesson%2070%20-%20Specialized%20Builders%20-%20Understanding%20Named%20Constructors.dart) |
| **Lesson 71: Making Promises to Your Code: Understanding the `late` Keyword** | 3 | [`Lesson 71 - Making Promises to Your Code - Understanding the late Keyword.dart`](Chapter%2011%20-%20Polymorphism%20%E2%80%93%20The%20Power%20of%20Flexibility/Lesson%2071%20-%20Making%20Promises%20to%20Your%20Code%20-%20Understanding%20the%20late%20Keyword.dart) |

### Chapter 12: Advanced OOP Concepts in Dart

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 72: The Copy-and-Combine Superpower: Understanding Mixins** | 2 | [`Lesson 72 - The Copy-and-Combine Superpower - Understanding Mixins.dart`](Chapter%2012%20-%20Advanced%20OOP%20Concepts%20in%20Dart/Lesson%2072%20-%20The%20Copy-and-Combine%20Superpower%20-%20Understanding%20Mixins.dart) |
| **Lesson 73: Combining Powers: Using Multiple Mixins Together** | 5 | [`Lesson 73 - Combining Powers - Using Multiple Mixins Together.dart`](Chapter%2012%20-%20Advanced%20OOP%20Concepts%20in%20Dart/Lesson%2073%20-%20Combining%20Powers%20-%20Using%20Multiple%20Mixins%20Together.dart) |
| **Lesson 74: The Invisible Parent: Understanding Dart's `Object` Class** | 5 | [`Lesson 74 - The Invisible Parent - Understanding Dart's Object Class.dart`](Chapter%2012%20-%20Advanced%20OOP%20Concepts%20in%20Dart/Lesson%2074%20-%20The%20Invisible%20Parent%20-%20Understanding%20Dart%27s%20Object%20Class.dart) |
| **Lesson 75: Building on the Fly: Understanding Anonymous Objects** | 3 | [`Lesson 75 - Building on the Fly - Understanding Anonymous Objects.dart`](Chapter%2012%20-%20Advanced%20OOP%20Concepts%20in%20Dart/Lesson%2075%20-%20Building%20on%20the%20Fly%20-%20Understanding%20Anonymous%20Objects.dart) |
| **Lesson 76: The Digital Menu: Understanding Enumerations (`enum`)** | 3 | [`Lesson 76 - The Digital Menu - Understanding Enumerations (enum).dart`](Chapter%2012%20-%20Advanced%20OOP%20Concepts%20in%20Dart/Lesson%2076%20-%20The%20Digital%20Menu%20-%20Understanding%20Enumerations%20%28enum%29.dart) |
| **Lesson 77: The Smart Manager: Understanding Factory Constructors** | 4 | [`Lesson 77 - The Smart Manager - Understanding Factory Constructors.dart`](Chapter%2012%20-%20Advanced%20OOP%20Concepts%20in%20Dart/Lesson%2077%20-%20The%20Smart%20Manager%20-%20Understanding%20Factory%20Constructors.dart) |
| **Lesson 78: The Flexible Data Box: Understanding Generics** | 3 | [`Lesson 78 - The Flexible Data Box - Understanding Generics.dart`](Chapter%2012%20-%20Advanced%20OOP%20Concepts%20in%20Dart/Lesson%2078%20-%20The%20Flexible%20Data%20Box%20-%20Understanding%20Generics.dart) |
| **Lesson 79: The Collection Filter: Iterating Through and Searching Collections** | 4 | [`Lesson 79 - The Collection Filter - Iterating Through and Searching Collections.dart`](Chapter%2012%20-%20Advanced%20OOP%20Concepts%20in%20Dart/Lesson%2079%20-%20The%20Collection%20Filter%20-%20Iterating%20Through%20and%20Searching%20Collections.dart) |
| **Lesson 80: The Universal Toolkit: Generic Functions and Collections** | 4 | [`Lesson 80 - The Universal Toolkit - Generic Functions and Collections.dart`](Chapter%2012%20-%20Advanced%20OOP%20Concepts%20in%20Dart/Lesson%2080%20-%20The%20Universal%20Toolkit%20-%20Generic%20Functions%20and%20Collections.dart) |

### Chapter 13: Precision Error Engineering: Custom Exceptions, Propagation, and Beyond

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 81: The Data Bundle: Understanding Records in Dart** | 5 | [`Lesson 81 - The Data Bundle - Understanding Records in Dart.dart`](Chapter%2013%20-%20Precision%20Error%20Engineering%20-%20Custom%20Exceptions%2C%20Propagation%2C%20and%20Beyond/Lesson%2081%20-%20The%20Data%20Bundle%20-%20Understanding%20Records%20in%20Dart.dart) |
| **Lesson 82: The Enforcer: Throwing Exceptions to Enforce Business Rules** | 6 | [`Lesson 82 - The Enforcer - Throwing Exceptions to Enforce Business Rules.dart`](Chapter%2013%20-%20Precision%20Error%20Engineering%20-%20Custom%20Exceptions%2C%20Propagation%2C%20and%20Beyond/Lesson%2082%20-%20The%20Enforcer%20-%20Throwing%20Exceptions%20to%20Enforce%20Business%20Rules.dart) |
| **Lesson 83: Giving Problems a Name: Creating Custom Exceptions** | 2 | [`Lesson 83 - Giving Problems a Name - Creating Custom Exceptions.dart`](Chapter%2013%20-%20Precision%20Error%20Engineering%20-%20Custom%20Exceptions%2C%20Propagation%2C%20and%20Beyond/Lesson%2083%20-%20Giving%20Problems%20a%20Name%20-%20Creating%20Custom%20Exceptions.dart) |
| **Lesson 84: The Relay Race: Understanding Exception Propagation and `rethrow`** | 2 | [`Lesson 84 - The Relay Race - Understanding Exception Propagation and rethrow.dart`](Chapter%2013%20-%20Precision%20Error%20Engineering%20-%20Custom%20Exceptions%2C%20Propagation%2C%20and%20Beyond/Lesson%2084%20-%20The%20Relay%20Race%20-%20Understanding%20Exception%20Propagation%20and%20rethrow.dart) |
| **Lesson 85: Beyond Exceptions: Exploring the `Result` Pattern** | 4 | [`Lesson 85 - Beyond Exceptions - Exploring the Result Pattern.dart`](Chapter%2013%20-%20Precision%20Error%20Engineering%20-%20Custom%20Exceptions%2C%20Propagation%2C%20and%20Beyond/Lesson%2085%20-%20Beyond%20Exceptions%20-%20Exploring%20the%20Result%20Pattern.dart) |
| **Lesson 86: The Ironclad Contract: Understanding Sealed Classes** | 1 | [`Lesson 86 - The Ironclad Contract - Understanding Sealed Classes.dart`](Chapter%2013%20-%20Precision%20Error%20Engineering%20-%20Custom%20Exceptions%2C%20Propagation%2C%20and%20Beyond/Lesson%2086%20-%20The%20Ironclad%20Contract%20-%20Understanding%20Sealed%20Classes.dart) |

### Chapter 14: Async Programming in Dart

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 87: Time Travel: Understanding the Foundations of Asynchronous Programming** | 1 | [`Lesson 87 - Time Travel - Understanding the Foundations of Asynchronous Programming.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2087%20-%20Time%20Travel%20-%20Understanding%20the%20Foundations%20of%20Asynchronous%20Programming.dart) |
| **Lesson 88: Bending Time: Writing Your First Asynchronous Dart Program** | 3 | [`Lesson 88 - Bending Time - Writing Your First Asynchronous Dart Program.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2088%20-%20Bending%20Time%20-%20Writing%20Your%20First%20Asynchronous%20Dart%20Program.dart) |
| **Lesson 89: The Anatomy of a Future: Understanding States, Callbacks, and the Event Loop** | 2 | [`Lesson 89 - The Anatomy of a Future - Understanding States, Callbacks, and the Event Loop.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2089%20-%20The%20Anatomy%20of%20a%20Future%20-%20Understanding%20States%2C%20Callbacks%2C%20and%20the%20Event%20Loop.dart) |
| **Lesson 90: Escaping Callback Hell: Mastering `async` and `await`** | 1 | [`Lesson 90 - Escaping Callback Hell - Mastering async and await.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2090%20-%20Escaping%20Callback%20Hell%20-%20Mastering%20async%20and%20await.dart) |
| **Lesson 91: Asynchronous Programming: Best Practices and Common Pitfalls** | 2 | [`Lesson 91 - Asynchronous Programming - Best Practices and Common Pitfalls.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2091%20-%20Asynchronous%20Programming%20-%20Best%20Practices%20and%20Common%20Pitfalls.dart) |
| **Lesson 92: Riding the Digital River: Understanding Streams** | 2 | [`Lesson 92 - Riding the Digital River - Understanding Streams.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2092%20-%20Riding%20the%20Digital%20River%20-%20Understanding%20Streams.dart) |
| **Lesson 93: Controlling the Flow: Understanding `StreamController`** | 4 | [`Lesson 93 - Controlling the Flow - Understanding StreamController.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2093%20-%20Controlling%20the%20Flow%20-%20Understanding%20StreamController.dart) |
| **Lesson 94: Sharing the River: Understanding Single-Subscription and Broadcast Streams** | 5 | [`Lesson 94 - Sharing the River - Understanding Single-Subscription and Broadcast Streams.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2094%20-%20Sharing%20the%20River%20-%20Understanding%20Single-Subscription%20and%20Broadcast%20Streams.dart) |
| **Lesson 95: The Stream Troubleshooter: Fixing Common Data Leaks** | 6 | [`Lesson 95 - The Stream Troubleshooter - Fixing Common Data Leaks.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2095%20-%20The%20Stream%20Troubleshooter%20-%20Fixing%20Common%20Data%20Leaks.dart) |
| **Lesson 96: The Stream Pipeline: Transforming Streams** | 4 | [`Lesson 96 - The Stream Pipeline - Transforming Streams.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2096%20-%20The%20Stream%20Pipeline%20-%20Transforming%20Streams.dart) |
| **Lesson 97: The Grand Finale: Building Real-World Stream Applications** | 3 | [`Lesson 97 - The Grand Finale - Building Real-World Stream Applications.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2097%20-%20The%20Grand%20Finale%20-%20Building%20Real-World%20Stream%20Applications.dart) |
| **Lesson 98: The Power of Persistent Storage: Working with Files in Dart** | 5 | [`Lesson 98 - Working with Files–The Power of Persistent Storage.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%2098%20-%20Working%20with%20Files%E2%80%93The%20Power%20of%20Persistent%20Storage.dart) |
| **Lesson 100: The Input Validator: Capturing and Validating User Input** | 3 | [`Lesson 100 - The Input Validator - Capturing and Validating User Input.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%20100%20-%20The%20Input%20Validator%20-%20Capturing%20and%20Validating%20User%20Input.dart) |
| **Lesson 101: The Ambassador: Designing a REST API Integration** | 2 | [`Lesson 101 - The Ambassador - Designing a REST API Integration.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%20101%20-%20The%20Ambassador%20-%20Designing%20a%20REST%20API%20Integration.dart) |
| **Lesson 102: The Cloud Messenger: Sending HTTP Requests and Handling Responses** | 3 | [`Lesson 102 - The Cloud Messenger – Launching HTTP Requests into the Cloud.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%20102%20-%20The%20Cloud%20Messenger%20%E2%80%93%20Launching%20HTTP%20Requests%20into%20the%20Cloud.dart) |
| **Lesson 103: The Translator: Decoding JSON Responses into Dart Data** | 1 | [`Lesson 103 - The Translator - Decoding JSON Responses into Dart Data.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%20103%20-%20The%20Translator%20-%20Decoding%20JSON%20Responses%20into%20Dart%20Data.dart) |
| **Lesson 104: The Designer: Formatting Weather Data and Multi-Day Forecasts** | 3 | [`Lesson 104 - The Designer - Formatting Weather Data and Multi-Day Forecasts.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%20104%20-%20The%20Designer%20-%20Formatting%20Weather%20Data%20and%20Multi-Day%20Forecasts.dart) |
| **Lesson 105: The Project Manager: Refactoring Code and Separating Responsibilities** | 3 | [`Lesson 105 - The Project Manager - Refactoring Code and Separating Responsibilities.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%20105%20-%20The%20Project%20Manager%20-%20Refactoring%20Code%20and%20Separating%20Responsibilities.dart) |
| **Lesson 106: Resilient Recovery: Building Error Handling and Application Flow** | 3 | [`Lesson 106 - Resilient Recovery - Building Error Handling and Application Flow.dart`](Chapter%2014%20-%20Async%20Programming%20in%20Dart/Lesson%20106%20-%20Resilient%20Recovery%20-%20Building%20Error%20Handling%20and%20Application%20Flow.dart) |

### Chapter 15: Project : Building a Smart Calculator

| Lesson | Runnable Examples | File |
| :--- | :---: | :--- |
| **Lesson 107: The Architecture Plan: Planning and Designing Your Smart Calculator** | 1 | [`Lesson 107 - The Architecture Plan - Planning and Designing Your Smart Calculator.dart`](Chapter%2015%20-%20Project%20-%20Building%20a%20Smart%20Calculator/Lesson%20107%20-%20The%20Architecture%20Plan%20-%20Planning%20and%20Designing%20Your%20Smart%20Calculator.dart) |
| **Lesson 108: The Scientist: Building the Core Mathematical Engine** | 1 | [`Lesson 108 - The Scientist - Building the Core Mathematical Engine.dart`](Chapter%2015%20-%20Project%20-%20Building%20a%20Smart%20Calculator/Lesson%20108%20-%20The%20Scientist%20-%20Building%20the%20Core%20Mathematical%20Engine.dart) |
| **Lesson 109: The Dashboard: Creating Interactive Menus and Bringing Your Calculator to Life** | 3 | [`Lesson 109 - The Dashboard - Creating Interactive Menus and Bringing Your Calculator to Life.dart`](Chapter%2015%20-%20Project%20-%20Building%20a%20Smart%20Calculator/Lesson%20109%20-%20The%20Dashboard%20-%20Creating%20Interactive%20Menus%20and%20Bringing%20Your%20Calculator%20to%20Life.dart) |
| **Lesson 110: The Shield: Building Robust Error Handling and Input Validation** | 2 | [`Lesson 110 - The Shield - Building Robust Error Handling and Input Validation.dart`](Chapter%2015%20-%20Project%20-%20Building%20a%20Smart%20Calculator/Lesson%20110%20-%20The%20Shield%20-%20Building%20Robust%20Error%20Handling%20and%20Input%20Validation.dart) |
| **Lesson 112: The Audit Log: Tracking Calculation History with Collections** | 4 | [`Lesson 112 - The Audit Log - Tracking Calculation History with Collections.dart`](Chapter%2015%20-%20Project%20-%20Building%20a%20Smart%20Calculator/Lesson%20112%20-%20The%20Audit%20Log%20-%20Tracking%20Calculation%20History%20with%20Collections.dart) |
| **Lesson 114: Persistent Storage: Saving and Restoring Calculator Data** | 3 | [`Lesson 114 - Persistent Storage - Saving and Restoring Calculator Data.dart`](Chapter%2015%20-%20Project%20-%20Building%20a%20Smart%20Calculator/Lesson%20114%20-%20Persistent%20Storage%20-%20Saving%20and%20Restoring%20Calculator%20Data.dart) |
| **Lesson 115: The Final Polish: Testing, Debugging, and Completing Your Project** | 1 | [`Lesson 115 - Final Polish - Testing, Debugging, and Completing Your Project.dart`](Chapter%2015%20-%20Project%20-%20Building%20a%20Smart%20Calculator/Lesson%20115%20-%20Final%20Polish%20-%20Testing%2C%20Debugging%2C%20and%20Completing%20Your%20Project.dart) |

---

## License

The companion source code in this repository is licensed under the [MIT License](LICENSE) — Copyright © 2026 Mohammed Abdelmoniem.

You are free to run, modify, and experiment with the code as part of your learning journey.
