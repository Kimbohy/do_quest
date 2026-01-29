import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';
import '../models/quest.dart';
import '../models/quest_sort_option.dart';
import '../providers/quest_provider.dart';
import '../theme/pixel_theme.dart';
import '../widgets/custom_title_bar.dart';
import '../widgets/pixel_widgets.dart';
import 'quest_detail_screen.dart';
import 'add_quest_screen.dart';
import '../widgets/player_stats_widget.dart';
import '../widgets/celebration_widget.dart';
import '../widgets/level_up_dialog.dart';

class QuestListScreen extends ConsumerStatefulWidget {
  const QuestListScreen({super.key});

  @override
  ConsumerState<QuestListScreen> createState() => _QuestListScreenState();
}

class _QuestListScreenState extends ConsumerState<QuestListScreen> {
  bool _showCompleted = false;
  Quest? _lastCompletedQuest;
  int? _levelUpTo;
  QuestSortOption _sortOption = QuestSortOption.createdNewest;

  @override
  Widget build(BuildContext context) {
    final questsAsync = ref.watch(questListProvider);
    final activeQuests = ref.watch(activeQuestsProvider);
    final completedQuests = ref.watch(completedQuestsProvider);

    return Scaffold(
      body: Column(
        children: [
          // Combined title bar and header
          GestureDetector(
            onPanStart: (_) {
              if (Theme.of(context).platform == TargetPlatform.windows ||
                  Theme.of(context).platform == TargetPlatform.linux ||
                  Theme.of(context).platform == TargetPlatform.macOS) {
                // Dynamic import to avoid issues on unsupported platforms
                try {
                  windowManager.startDragging();
                } catch (e) {
                  // Ignore on platforms without window_manager
                }
              }
            },
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: PixelTheme.surface,
                border: Border(
                  bottom: BorderSide(color: PixelTheme.primary, width: 2),
                ),
              ),
              child: Row(
                children: [
                  // Custom title bar buttons on left
                  const CustomTitleBar(),

                  // Centered quest log title
                  Expanded(
                    child: Center(
                      child: Text(
                        '⚔️ QUEST LOG ⚔️',
                        style: PixelTheme.pixelText(
                          fontSize: 14,
                          color: PixelTheme.textPrimary,
                        ),
                      ),
                    ),
                  ),

                  // Empty space on right for balance
                  const SizedBox(width: 120),
                ],
              ),
            ),
          ),

          Expanded(
            child: Stack(
              children: [
                Column(
                  children: [
                    // Player Stats Header
                    const PlayerStatsWidget(),

                    // Quest Filter Tabs
                    Container(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: PixelButton(
                              text: 'ACTIVE',
                              onPressed: () =>
                                  setState(() => _showCompleted = false),
                              color: !_showCompleted
                                  ? PixelTheme.primary
                                  : PixelTheme.surfaceLight,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: PixelButton(
                              text: 'DONE',
                              onPressed: () =>
                                  setState(() => _showCompleted = true),
                              color: _showCompleted
                                  ? PixelTheme.success
                                  : PixelTheme.surfaceLight,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Quest List
                    Expanded(
                      child: questsAsync.when(
                        data: (_) {
                          final quests = _showCompleted
                              ? completedQuests
                              : activeQuests;
                          final sortedQuests = _sortQuests(quests);

                          if (sortedQuests.isEmpty) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    _showCompleted
                                        ? Icons.check_circle
                                        : Icons.explore,
                                    size: 64,
                                    color: PixelTheme.textSecondary,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    _showCompleted
                                        ? 'NO QUESTS\nCOMPLETED YET'
                                        : 'NO ACTIVE\nQUESTS',
                                    textAlign: TextAlign.center,
                                    style: PixelTheme.pixelText(
                                      fontSize: 10,
                                      color: PixelTheme.textSecondary,
                                    ),
                                  ),
                                  if (!_showCompleted) ...[
                                    const SizedBox(height: 24),
                                    PixelButton(
                                      text: 'START NEW QUEST',
                                      onPressed: () =>
                                          _showAddQuestDialog(context),
                                      icon: Icons.add,
                                    ),
                                  ],
                                ],
                              ),
                            );
                          }

                          return ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount:
                                sortedQuests.length + 1, // +1 for sort button
                            itemBuilder: (context, index) {
                              if (index == 0) {
                                // Sort button at top
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: PixelButton(
                                    text: 'SORT: ${_sortOption.label}',
                                    onPressed: _showSortDialog,
                                    icon: Icons.sort,
                                    isSmall: true,
                                    color: PixelTheme.surfaceLight,
                                  ),
                                );
                              }

                              final quest = sortedQuests[index - 1];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _QuestCard(
                                  quest: quest,
                                  onTap: () => _showQuestDetail(context, quest),
                                  onComplete: () => _completeQuest(quest),
                                  onDelete: () => _deleteQuest(quest),
                                ),
                              );
                            },
                          );
                        },
                        loading: () => const Center(
                          child: CircularProgressIndicator(
                            color: PixelTheme.accent,
                          ),
                        ),
                        error: (error, stack) => Center(
                          child: Text(
                            'ERROR:\n$error',
                            textAlign: TextAlign.center,
                            style: PixelTheme.pixelText(
                              fontSize: 8,
                              color: PixelTheme.danger,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // Celebration overlay
                if (_lastCompletedQuest != null)
                  CelebrationWidget(
                    quest: _lastCompletedQuest!,
                    onDismiss: () => setState(() => _lastCompletedQuest = null),
                  ),

                // Level up overlay
                if (_levelUpTo != null)
                  LevelUpDialog(
                    newLevel: _levelUpTo!,
                    onDismiss: () => setState(() => _levelUpTo = null),
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: !_showCompleted
          ? FloatingActionButton(
              onPressed: () => _showAddQuestDialog(context),
              child: const Icon(Icons.add, size: 32),
            )
          : null,
    );
  }

  void _showAddQuestDialog(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const AddQuestScreen()));
  }

  void _showQuestDetail(BuildContext context, Quest quest) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => QuestDetailScreen(quest: quest)),
    );
  }

  Future<void> _completeQuest(Quest quest) async {
    final statsAsync = ref.read(playerStatsProvider);
    final oldLevel = statsAsync.when(
      data: (stats) => stats.level,
      loading: () => 1,
      error: (error, stackTrace) => 1,
    );

    await ref.read(questListProvider.notifier).completeQuest(quest);

    setState(() => _lastCompletedQuest = quest);

    // Check for level up
    await Future.delayed(const Duration(milliseconds: 100));
    final newStatsAsync = ref.read(playerStatsProvider);
    final newLevel = newStatsAsync.when(
      data: (stats) => stats.level,
      loading: () => oldLevel,
      error: (error, stackTrace) => oldLevel,
    );

    if (newLevel > oldLevel) {
      // Show level up after celebration
      await Future.delayed(const Duration(seconds: 3));
      if (mounted) {
        setState(() => _levelUpTo = newLevel);
      }
    }
  }

  Future<void> _deleteQuest(Quest quest) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: PixelTheme.surface,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        title: Text(
          'ABANDON QUEST?',
          style: PixelTheme.pixelText(fontSize: 12),
        ),
        content: Text(
          'This action cannot be undone.',
          style: PixelTheme.pixelText(fontSize: 8),
        ),
        actions: [
          PixelButton(
            text: 'CANCEL',
            onPressed: () => Navigator.of(context).pop(false),
            color: PixelTheme.surfaceLight,
            isSmall: true,
          ),
          const SizedBox(width: 8),
          PixelButton(
            text: 'DELETE',
            onPressed: () => Navigator.of(context).pop(true),
            color: PixelTheme.danger,
            isSmall: true,
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(questListProvider.notifier).deleteQuest(quest.id);
    }
  }

  List<Quest> _sortQuests(List<Quest> quests) {
    final sorted = List<Quest>.from(quests);

    switch (_sortOption) {
      case QuestSortOption.createdNewest:
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case QuestSortOption.createdOldest:
        sorted.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      case QuestSortOption.difficultyAsc:
        sorted.sort((a, b) => a.difficulty.index.compareTo(b.difficulty.index));
      case QuestSortOption.difficultyDesc:
        sorted.sort((a, b) => b.difficulty.index.compareTo(a.difficulty.index));
      case QuestSortOption.alphabetical:
        sorted.sort(
          (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        );
    }

    return sorted;
  }

  void _showSortDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: PixelTheme.surface,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        title: Text('SORT BY', style: PixelTheme.pixelText(fontSize: 12)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: QuestSortOption.values.map((option) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: PixelButton(
                text: option.label,
                onPressed: () {
                  setState(() => _sortOption = option);
                  Navigator.of(context).pop();
                },
                color: _sortOption == option
                    ? PixelTheme.primary
                    : PixelTheme.surfaceLight,
                isSmall: true,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _QuestCard extends StatelessWidget {
  final Quest quest;
  final VoidCallback onTap;
  final VoidCallback? onComplete;
  final VoidCallback? onDelete;

  const _QuestCard({
    required this.quest,
    required this.onTap,
    this.onComplete,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return PixelCard(
      onTap: onTap,
      color: quest.isCompleted
          ? PixelTheme.surfaceLight.withValues(alpha: 0.5)
          : PixelTheme.surface,
      borderColor: quest.difficulty.color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  quest.title,
                  style: PixelTheme.pixelText(
                    fontSize: 10,
                    color: quest.isCompleted
                        ? PixelTheme.textSecondary
                        : PixelTheme.textPrimary,
                  ),
                ),
              ),
              PixelBadge(
                text: quest.difficulty.label.toUpperCase(),
                color: quest.difficulty.color,
              ),
            ],
          ),
          if (quest.description.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              quest.description,
              style: PixelTheme.pixelText(
                fontSize: 7,
                color: PixelTheme.textSecondary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 12),
          const PixelDivider(),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.star, size: 12, color: PixelTheme.accent),
              const SizedBox(width: 4),
              Text(
                '+${quest.difficulty.exp} EXP',
                style: PixelTheme.pixelText(fontSize: 8),
              ),
              const SizedBox(width: 12),
              Icon(Icons.monetization_on, size: 12, color: PixelTheme.gold),
              const SizedBox(width: 4),
              Text(
                '+${quest.difficulty.gold} GOLD',
                style: PixelTheme.pixelText(fontSize: 8),
              ),
              const Spacer(),
              if (!quest.isCompleted && onComplete != null)
                PixelButton(
                  text: 'DONE',
                  onPressed: onComplete!,
                  color: PixelTheme.success,
                  icon: Icons.check,
                  isSmall: true,
                ),
              if (!quest.isCompleted && onDelete != null) ...[
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.delete, size: 16),
                  color: PixelTheme.danger,
                  onPressed: onDelete,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
