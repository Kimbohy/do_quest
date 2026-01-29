class PlayerStats {
  final int level;
  final int exp;
  final int gold;
  final int questsCompleted;
  final int totalQuests;

  PlayerStats({
    this.level = 1,
    this.exp = 0,
    this.gold = 0,
    this.questsCompleted = 0,
    this.totalQuests = 0,
  });

  int get expToNextLevel => level * 100;

  double get expProgress => exp / expToNextLevel;

  PlayerStats copyWith({
    int? level,
    int? exp,
    int? gold,
    int? questsCompleted,
    int? totalQuests,
  }) {
    return PlayerStats(
      level: level ?? this.level,
      exp: exp ?? this.exp,
      gold: gold ?? this.gold,
      questsCompleted: questsCompleted ?? this.questsCompleted,
      totalQuests: totalQuests ?? this.totalQuests,
    );
  }

  PlayerStats addReward(int expGained, int goldGained) {
    int newExp = exp + expGained;
    int newLevel = level;

    // Level up if enough exp
    while (newExp >= newLevel * 100) {
      newExp -= newLevel * 100;
      newLevel++;
    }

    return copyWith(
      level: newLevel,
      exp: newExp,
      gold: gold + goldGained,
      questsCompleted: questsCompleted + 1,
    );
  }

  PlayerStats removeReward(int expLost, int goldLost) {
    int newExp = exp - expLost;
    int newLevel = level;

    // De-level if exp goes negative
    while (newExp < 0 && newLevel > 1) {
      newLevel--;
      newExp += newLevel * 100;
    }

    // Ensure exp doesn't go below 0 at level 1
    if (newExp < 0) {
      newExp = 0;
    }

    return copyWith(
      level: newLevel,
      exp: newExp,
      gold: (gold - goldLost).clamp(0, gold), // Don't go negative
      questsCompleted: (questsCompleted - 1).clamp(0, questsCompleted),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'level': level,
      'exp': exp,
      'gold': gold,
      'questsCompleted': questsCompleted,
      'totalQuests': totalQuests,
    };
  }

  factory PlayerStats.fromJson(Map<String, dynamic> json) {
    return PlayerStats(
      level: json['level'] as int? ?? 1,
      exp: json['exp'] as int? ?? 0,
      gold: json['gold'] as int? ?? 0,
      questsCompleted: json['questsCompleted'] as int? ?? 0,
      totalQuests: json['totalQuests'] as int? ?? 0,
    );
  }
}
