import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/quest.dart';
import '../models/player_stats.dart';
import '../repositories/quest_repository.dart';
import 'package:uuid/uuid.dart';

final questRepositoryProvider = Provider((ref) => QuestRepository());

// Quest list state
class QuestListNotifier extends StateNotifier<AsyncValue<List<Quest>>> {
  QuestListNotifier(this.repository) : super(const AsyncValue.loading()) {
    loadQuests();
  }

  final QuestRepository repository;

  Future<void> loadQuests() async {
    state = const AsyncValue.loading();
    try {
      final quests = await repository.getQuests();
      state = AsyncValue.data(quests);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> addQuest({
    required String title,
    required String description,
    required QuestDifficulty difficulty,
  }) async {
    final quest = Quest(
      id: const Uuid().v4(),
      title: title,
      description: description,
      difficulty: difficulty,
    );

    await repository.addQuest(quest);

    // Update total quests in stats
    final statsNotifier = QuestListNotifier.statsNotifier;
    if (statsNotifier != null) {
      final currentStats = await repository.getPlayerStats();
      await repository.savePlayerStats(
        currentStats.copyWith(totalQuests: currentStats.totalQuests + 1),
      );
      statsNotifier.loadStats();
    }

    await loadQuests();
  }

  Future<void> completeQuest(Quest quest) async {
    final completedQuest = quest.copyWith(
      isCompleted: true,
      completedAt: DateTime.now(),
    );

    await repository.updateQuest(completedQuest);

    // Update player stats with rewards
    final statsNotifier = QuestListNotifier.statsNotifier;
    if (statsNotifier != null) {
      final currentStats = await repository.getPlayerStats();
      final newStats = currentStats.addReward(
        quest.difficulty.exp,
        quest.difficulty.gold,
      );
      await repository.savePlayerStats(newStats);
      statsNotifier.loadStats();
    }

    await loadQuests();
  }

  Future<void> uncompleteQuest(Quest quest) async {
    final uncompletedQuest = quest.copyWith(
      isCompleted: false,
      completedAt: null,
    );

    await repository.updateQuest(uncompletedQuest);

    // Reverse player stats rewards
    final statsNotifier = QuestListNotifier.statsNotifier;
    if (statsNotifier != null) {
      final currentStats = await repository.getPlayerStats();
      final newStats = currentStats.removeReward(
        quest.difficulty.exp,
        quest.difficulty.gold,
      );
      await repository.savePlayerStats(newStats);
      statsNotifier.loadStats();
    }

    await loadQuests();
  }

  Future<void> deleteQuest(String questId) async {
    await repository.deleteQuest(questId);

    // Update total quests in stats
    final statsNotifier = QuestListNotifier.statsNotifier;
    if (statsNotifier != null) {
      final currentStats = await repository.getPlayerStats();
      await repository.savePlayerStats(
        currentStats.copyWith(totalQuests: currentStats.totalQuests - 1),
      );
      statsNotifier.loadStats();
    }

    await loadQuests();
  }

  Future<void> updateQuest(Quest quest) async {
    await repository.updateQuest(quest);
    await loadQuests();
  }

  // Static reference for stats notifier
  static PlayerStatsNotifier? statsNotifier;
  static void setStatsNotifier(PlayerStatsNotifier notifier) {
    statsNotifier = notifier;
  }
}

final questListProvider =
    StateNotifierProvider<QuestListNotifier, AsyncValue<List<Quest>>>((ref) {
      final repository = ref.watch(questRepositoryProvider);
      return QuestListNotifier(repository);
    });

// Player stats state
class PlayerStatsNotifier extends StateNotifier<AsyncValue<PlayerStats>> {
  PlayerStatsNotifier(this.repository) : super(const AsyncValue.loading()) {
    loadStats();
    QuestListNotifier.setStatsNotifier(this);
  }

  final QuestRepository repository;

  Future<void> loadStats() async {
    state = const AsyncValue.loading();
    try {
      final stats = await repository.getPlayerStats();
      state = AsyncValue.data(stats);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

final playerStatsProvider =
    StateNotifierProvider<PlayerStatsNotifier, AsyncValue<PlayerStats>>((ref) {
      final repository = ref.watch(questRepositoryProvider);
      return PlayerStatsNotifier(repository);
    });

// Filtered quest providers
final activeQuestsProvider = Provider<List<Quest>>((ref) {
  final questsAsync = ref.watch(questListProvider);
  return questsAsync.when(
    data: (quests) => quests.where((q) => !q.isCompleted).toList(),
    loading: () => [],
    error: (error, stackTrace) => [],
  );
});

final completedQuestsProvider = Provider<List<Quest>>((ref) {
  final questsAsync = ref.watch(questListProvider);
  return questsAsync.when(
    data: (quests) => quests.where((q) => q.isCompleted).toList(),
    loading: () => [],
    error: (error, stackTrace) => [],
  );
});
