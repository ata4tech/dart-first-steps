// ============================================================================
// Book:    Dart First Steps: Master the Fundamentals of Dart for Modern App Development
// Chapter: Chapter 6 — Null Safety: Scope and Collections
// Lesson:  Lesson 46: The Twin Check: Understanding Collection Equality and Identity
// Run:     dart run "Chapter 6 - Null Safety, Scope and Collections/Lesson 46 - The Twin Check - Understanding Collection Equality and Identity.dart"
// ============================================================================

import "package:collection/collection.dart";
import 'package:collection/collection.dart';

// ----------------------------------------------------------------------------
// Example 1: The Illusion: Identity vs. Value
// ----------------------------------------------------------------------------
void example1_theIllusionIdentityVs() {
  Map<String, int> vault1 = {"Gold": 100};
  Map<String, int> vault2 = {"Gold": 100};

  // Are these two vaults equal?
  print("Do the vaults match? ${vault1 == vault2}");
}

// ----------------------------------------------------------------------------
// Example 2: 👀 Recognize: The Identical Twins
// ----------------------------------------------------------------------------
void example2_recognizeTheIdenticalTwins() {
  Map<String, int> vault1 = {"Gold": 100};

  // Both variables now refer to the same Map.
  Map<String, int> vault3 = vault1;
  print("Do they match? ${vault1 == vault3}");
}

// ----------------------------------------------------------------------------
// Example 3: Manual Map Comparison (Looking Inside)
// ----------------------------------------------------------------------------
// Checks whether two Maps contain the same Keys and Values.
bool checkVaultEquality(
  Map<String, int> firstVault,
  Map<String, int> secondVault,
) {
  // 1. Different sizes mean different contents.
  if (firstVault.length != secondVault.length) {
    return false;
  }

  // 2. Check every entry in the first Map.
  for (var entry in firstVault.entries) {

    // 3. Check whether the second Map has the same Key and Value.
    if (!secondVault.containsKey(entry.key) ||
        secondVault[entry.key] != entry.value) {
      return false;
    }
  }

  // 4. Every entry matches, so the Maps are equal.
  return true;
}

void example3_manualMapComparisonLooking() {
  Map<String, int> vaultA = {
    "Gold": 100,
    "Silver": 50,
  };

  Map<String, int> vaultB = {
    "Gold": 100,
    "Silver": 50,
  };

  bool match = checkVaultEquality(vaultA, vaultB);
  print("Do the contents match? $match");
}

// ----------------------------------------------------------------------------
// Example 4: The Professional Shortcut (The Collection Package)
// ----------------------------------------------------------------------------
void example4_theProfessionalShortcutThe() {
  Map<String, int> vaultA = {
    "Gold": 100,
    "Silver": 50,
  };

  Map<String, int> vaultB = {
    "Gold": 100,
    "Silver": 50,
  };

  // 2. Compare the contents of both Maps.
  bool areEqual = const MapEquality().equals(vaultA, vaultB);

  print("Do the vaults match? $areEqual");
}

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): The Professional Shortcut (The Collection Package)
// ----------------------------------------------------------------------------
// const MapEquality().equals(vaultA, vaultB);

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lists: Order Is Everything
// ----------------------------------------------------------------------------
// [ "Apple", "Banana" ]

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Lists: Order Is Everything
// ----------------------------------------------------------------------------
// [ "Banana", "Apple" ]

// ----------------------------------------------------------------------------
// Reference Snippet (Inline syntax snippet): Sets: Only Membership Matters
// ----------------------------------------------------------------------------
// {"Alice", "Bob"}
// {"Bob", "Alice"}

// ----------------------------------------------------------------------------
// Example 5: Sets: Only Membership Matters
// ----------------------------------------------------------------------------
void example5_setsOnlyMembershipMatters() {
  // Lists: Items must appear in the same order.
  List<int> scores1 = [10, 20, 30];
  List<int> scores2 = [10, 20, 30];
  bool listsMatch = const ListEquality().equals(scores1, scores2);

  // Sets: The order does not matter.
  Set<String> tags1 = {"new", "sale"};
  Set<String> tags2 = {"sale", "new"};

  bool setsMatch = const SetEquality().equals(tags1, tags2);
  print("Lists match? $listsMatch");
  print("Sets match? $setsMatch");
}

// ----------------------------------------------------------------------------
// Example 6: ✍️ Write & Modify: The High Score Analyzer
// ----------------------------------------------------------------------------
void example6_writeModifyTheHigh() {
  // The quiz participants and their scores.
  Map<String, int> quizScores = {
    "Alice": 95,
    "Bob": 87,
    "Carol": 92,
    "David": 78,
  };

  // 1. Variables to store the winner's information.
  String? topScorer;

  // Start with a value lower than any possible quiz score.
  int maxScore = -1;

  // 2. Check every student's score.
  for (var entry in quizScores.entries) {

    if (entry.value > maxScore) {
      // We found a higher score!
      maxScore = entry.value;
      topScorer = entry.key;
    }
  }
  // 3. Display the winner.
  print("Top scorer: $topScorer with $maxScore points!");
}

// ============================================================================
// Main Entry Point — Runs All Lesson Examples
// ============================================================================
void main() {
  print('============================================================');
  print('Lesson 46: The Twin Check: Understanding Collection Equality and Identity');
  print('============================================================');

  print('\n--- Example 1: The Illusion: Identity vs. Value ---');
  example1_theIllusionIdentityVs();

  print('\n--- Example 2: 👀 Recognize: The Identical Twins ---');
  example2_recognizeTheIdenticalTwins();

  print('\n--- Example 3: Manual Map Comparison (Looking Inside) ---');
  example3_manualMapComparisonLooking();

  print('\n--- Example 4: The Professional Shortcut (The Collection Package) ---');
  example4_theProfessionalShortcutThe();

  print('\n--- Example 5: Sets: Only Membership Matters ---');
  example5_setsOnlyMembershipMatters();

  print('\n--- Example 6: ✍️ Write & Modify: The High Score Analyzer ---');
  example6_writeModifyTheHigh();
}
