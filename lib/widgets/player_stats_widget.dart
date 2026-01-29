import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/quest_provider.dart';
import '../theme/pixel_theme.dart';
import '../widgets/pixel_widgets.dart';

class PlayerStatsWidget extends ConsumerWidget {
  const PlayerStatsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(playerStatsProvider);

    return statsAsync.when(
      data: (stats) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: PixelTheme.surface,
            border: Border(
              bottom: BorderSide(
                color: PixelTheme.primary,
                width: 2,
              ),
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: PixelTheme.pixelBorder(
                              color: PixelTheme.primary,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.shield,
                                  size: 16,
                                  color: PixelTheme.accent,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'LVL ${stats.level}',
                                  style: PixelTheme.pixelText(fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Row(
                            children: [
                              const Icon(
                                Icons.monetization_on,
                                size: 16,
                                color: PixelTheme.gold,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${stats.gold}',
                                style: PixelTheme.pixelText(
                                  fontSize: 10,
                                  color: PixelTheme.gold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'QUESTS: ${stats.questsCompleted}/${stats.totalQuests}',
                        style: PixelTheme.pixelText(
                          fontSize: 7,
                          color: PixelTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  // Character avatar (pixel art style)
                  Container(
                    width: 60,
                    height: 60,
                    decoration: PixelTheme.pixelBorder(
                      color: PixelTheme.surfaceLight,
                      borderColor: PixelTheme.accent,
                    ),
                    child: Center(
                      child: Text(
                        '🗡️',
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              PixelProgressBar(
                progress: stats.expProgress,
                fillColor: PixelTheme.accent,
                label:
                    'EXP: ${stats.exp}/${stats.expToNextLevel}',
                height: 16,
              ),
            ],
          ),
        );
      },
      loading: () => Container(
        padding: const EdgeInsets.all(16),
        child: const Center(
          child: CircularProgressIndicator(
            color: PixelTheme.accent,
          ),
        ),
      ),
      error: (error, stack) => Container(
        padding: const EdgeInsets.all(16),
        child: Text(
          'ERROR LOADING STATS',
          style: PixelTheme.pixelText(
            fontSize: 8,
            color: PixelTheme.danger,
          ),
        ),
      ),
    );
  }
}
