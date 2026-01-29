import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/quest.dart';
import '../providers/quest_provider.dart';
import '../theme/pixel_theme.dart';
import '../widgets/pixel_widgets.dart';
import 'quest_detail_screen.dart';
import 'add_quest_screen.dart';
import '../widgets/player_stats_widget.dart';
import '../widgets/celebration_widget.dart';

class QuestListScreen extends ConsumerStatefulWidget {
  const QuestListScreen({super.key});

  @override
  ConsumerState<QuestListScreen> createState() => _QuestListScreenState();
}

class _QuestListScreenState extends ConsumerState<QuestListScreen> {
  bool _showCompleted = false;
  Quest? _lastCompletedQuest;

  @override
  Widget build(BuildContext context) {
    final questsAsync = ref.watch(questListProvider);
    final activeQuests = ref.watch(activeQuestsProvider);
    final completedQuests = ref.watch(completedQuestsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('⚔️ QUEST LOG ⚔️'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(
            height: 2,
            color: PixelTheme.primary,
          ),
        ),
      ),
      body: Stack(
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
                        onPressed: () => setState(() => _showCompleted = false),
                        color: !_showCompleted
                            ? PixelTheme.primary
                            : PixelTheme.surfaceLight,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: PixelButton(
                        text: 'DONE',
                        onPressed: () => setState(() => _showCompleted = true),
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
                    final quests = _showCompleted ? completedQuests : activeQuests;
                    
                    if (quests.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _showCompleted ? Icons.check_circle : Icons.explore,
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
                                onPressed: () => _showAddQuestDialog(context),
                                icon: Icons.add,
                              ),
                            ],
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: quests.length,
                      itemBuilder: (context, index) {
                        final quest = quests[index];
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
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const AddQuestScreen(),
      ),
    );
  }

  void _showQuestDetail(BuildContext context, Quest quest) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => QuestDetailScreen(quest: quest),
      ),
    );
  }

  Future<void> _completeQuest(Quest quest) async {
    await ref.read(questListProvider.notifier).completeQuest(quest);
    setState(() => _lastCompletedQuest = quest);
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
              Icon(
                Icons.star,
                size: 12,
                color: PixelTheme.accent,
              ),
              const SizedBox(width: 4),
              Text(
                '+${quest.difficulty.exp} EXP',
                style: PixelTheme.pixelText(fontSize: 8),
              ),
              const SizedBox(width: 12),
              Icon(
                Icons.monetization_on,
                size: 12,
                color: PixelTheme.gold,
              ),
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
