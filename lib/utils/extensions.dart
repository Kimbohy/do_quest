import '../models/quest.dart';
import '../models/player_stats.dart';

/// Extension methods for Quest-related functionality
extension QuestExtensions on Quest {
  /// Returns true if the quest was created today
  bool get isCreatedToday {
    final now = DateTime.now();
    return createdAt.year == now.year &&
        createdAt.month == now.month &&
        createdAt.day == now.day;
  }

  /// Returns true if the quest was completed today
  bool get isCompletedToday {
    if (completedAt == null) return false;
    final now = DateTime.now();
    return completedAt!.year == now.year &&
        completedAt!.month == now.month &&
        completedAt!.day == now.day;
  }

  /// Returns the age of the quest in days
  int get ageInDays {
    return DateTime.now().difference(createdAt).inDays;
  }
}

/// Extension methods for PlayerStats
extension PlayerStatsExtensions on PlayerStats {
  /// Returns the completion rate as a percentage
  double get completionRate {
    if (totalQuests == 0) return 0.0;
    return (questsCompleted / totalQuests) * 100;
  }

  /// Returns true if the player is at max level (100)
  bool get isMaxLevel => level >= 100;

  /// Returns the number of quests needed to level up (rough estimate)
  int get questsToNextLevel {
    final expNeeded = expToNextLevel - exp;
    // Average exp per quest (assuming medium difficulty)
    const avgExp = 25;
    return (expNeeded / avgExp).ceil();
  }
}
