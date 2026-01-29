import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/quest.dart';
import '../providers/quest_provider.dart';
import '../theme/pixel_theme.dart';
import '../utils/error_handler.dart';
import '../widgets/pixel_widgets.dart';
import 'edit_quest_screen.dart';

class QuestDetailScreen extends ConsumerWidget {
  final Quest quest;

  const QuestDetailScreen({super.key, required this.quest});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QUEST DETAILS'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          if (!quest.isCompleted)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _editQuest(context),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PixelCard(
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
                            fontSize: 12,
                            color: PixelTheme.textPrimary,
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
                    const SizedBox(height: 16),
                    const PixelDivider(),
                    const SizedBox(height: 16),
                    Text(
                      'DESCRIPTION',
                      style: PixelTheme.pixelText(
                        fontSize: 8,
                        color: PixelTheme.accent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      quest.description,
                      style: PixelTheme.pixelText(
                        fontSize: 8,
                        color: PixelTheme.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            PixelCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'REWARDS',
                    style: PixelTheme.pixelText(
                      fontSize: 10,
                      color: PixelTheme.accent,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.star, size: 24, color: PixelTheme.accent),
                      const SizedBox(width: 8),
                      Text(
                        '+${quest.difficulty.exp} EXP',
                        style: PixelTheme.pixelText(fontSize: 10),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.monetization_on,
                        size: 24,
                        color: PixelTheme.gold,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '+${quest.difficulty.gold} GOLD',
                        style: PixelTheme.pixelText(fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            PixelCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'QUEST INFO',
                    style: PixelTheme.pixelText(
                      fontSize: 10,
                      color: PixelTheme.accent,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(
                    label: 'STATUS',
                    value: quest.isCompleted ? 'COMPLETED' : 'ACTIVE',
                    valueColor: quest.isCompleted
                        ? PixelTheme.success
                        : PixelTheme.secondary,
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    label: 'CREATED',
                    value: _formatDate(quest.createdAt),
                  ),
                  if (quest.completedAt != null) ...[
                    const SizedBox(height: 8),
                    _InfoRow(
                      label: 'COMPLETED',
                      value: _formatDate(quest.completedAt!),
                    ),
                  ],
                ],
              ),
            ),
            if (quest.isCompleted) ...[
              const SizedBox(height: 24),
              PixelButton(
                text: 'UNDO COMPLETE',
                onPressed: () => _undoComplete(context, ref),
                icon: Icons.undo,
                color: PixelTheme.warning,
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _editQuest(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => EditQuestScreen(quest: quest)),
    );
  }

  Future<void> _undoComplete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: PixelTheme.surface,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        title: Text(
          'UNDO COMPLETION?',
          style: PixelTheme.pixelText(fontSize: 12),
        ),
        content: Text(
          'This will return the quest to active status and reverse the rewards (${quest.difficulty.exp} EXP and ${quest.difficulty.gold} GOLD).',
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
            text: 'UNDO',
            onPressed: () => Navigator.of(context).pop(true),
            color: PixelTheme.warning,
            isSmall: true,
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(questListProvider.notifier).uncompleteQuest(quest);

      if (context.mounted) {
        ErrorHandler.showInfo(
          context,
          'Quest returned to active! -${quest.difficulty.exp} EXP, -${quest.difficulty.gold} GOLD',
        );
        Navigator.of(context).pop(); // Return to quest list
      }
    }
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: PixelTheme.pixelText(
            fontSize: 8,
            color: PixelTheme.textSecondary,
          ),
        ),
        Text(
          value,
          style: PixelTheme.pixelText(
            fontSize: 8,
            color: valueColor ?? PixelTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}
