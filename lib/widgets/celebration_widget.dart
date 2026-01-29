import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import '../models/quest.dart';
import '../theme/pixel_theme.dart';
import '../widgets/pixel_widgets.dart';

class CelebrationWidget extends StatefulWidget {
  final Quest quest;
  final VoidCallback onDismiss;

  const CelebrationWidget({
    super.key,
    required this.quest,
    required this.onDismiss,
  });

  @override
  State<CelebrationWidget> createState() => _CelebrationWidgetState();
}

class _CelebrationWidgetState extends State<CelebrationWidget> {
  late ConfettiController _leftConfettiController;
  late ConfettiController _rightConfettiController;

  @override
  void initState() {
    super.initState();
    _leftConfettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );
    _rightConfettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );

    _leftConfettiController.play();
    _rightConfettiController.play();

    // Auto dismiss after 3 seconds
    // Future.delayed(const Duration(seconds: 3), () {
    //   if (mounted) {
    //     _dismiss();
    //   }
    // });
  }

  @override
  void dispose() {
    _leftConfettiController.dispose();
    _rightConfettiController.dispose();
    super.dispose();
  }

  void _dismiss() {
    if (mounted) {
      widget.onDismiss();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _dismiss,
      child: Container(
        color: Colors.black.withValues(alpha: 0.8),
        child: Stack(
          children: [
            // Left confetti from bottom
            Align(
              alignment: Alignment.bottomLeft,
              child: ConfettiWidget(
                confettiController: _leftConfettiController,
                blastDirection: -0.7, // Up and to the right
                blastDirectionality: BlastDirectionality.explosive,
                particleDrag: 0.03,
                emissionFrequency: 0.03,
                numberOfParticles: 20,
                gravity: 0.15,
                minBlastForce: 15,
                maxBlastForce: 30,
                colors: const [
                  PixelTheme.primary,
                  PixelTheme.secondary,
                  PixelTheme.accent,
                  PixelTheme.success,
                  PixelTheme.gold,
                ],
                createParticlePath: (size) {
                  // Create small square confetti for pixel effect
                  final path = Path();
                  path.addRect(
                    Rect.fromLTWH(0, 0, size.width * 0.3, size.height * 0.3),
                  );
                  return path;
                },
              ),
            ),
            // Right confetti from bottom
            Align(
              alignment: Alignment.bottomRight,
              child: ConfettiWidget(
                confettiController: _rightConfettiController,
                blastDirection: -2.4, // Up and to the left
                blastDirectionality: BlastDirectionality.explosive,
                particleDrag: 0.03,
                emissionFrequency: 0.03,
                numberOfParticles: 20,
                gravity: 0.15,
                minBlastForce: 15,
                maxBlastForce: 30,
                colors: const [
                  PixelTheme.primary,
                  PixelTheme.secondary,
                  PixelTheme.accent,
                  PixelTheme.success,
                  PixelTheme.gold,
                ],
                createParticlePath: (size) {
                  // Create small square confetti for pixel effect
                  final path = Path();
                  path.addRect(
                    Rect.fromLTWH(0, 0, size.width * 0.3, size.height * 0.3),
                  );
                  return path;
                },
              ),
            ),

            // Celebration card
            Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: PixelCard(
                  borderColor: widget.quest.difficulty.color,
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Quest complete title
                        Text(
                          '⭐ QUEST COMPLETE! ⭐',
                          textAlign: TextAlign.center,
                          style: PixelTheme.pixelText(
                            fontSize: 12,
                            color: PixelTheme.accent,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const PixelDivider(),
                        const SizedBox(height: 16),

                        // Quest title
                        Text(
                          widget.quest.title,
                          textAlign: TextAlign.center,
                          style: PixelTheme.pixelText(fontSize: 10),
                        ),
                        const SizedBox(height: 24),

                        // Rewards
                        Text(
                          'REWARDS EARNED:',
                          style: PixelTheme.pixelText(
                            fontSize: 9,
                            color: PixelTheme.secondary,
                          ),
                        ),
                        const SizedBox(height: 12),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: PixelTheme.pixelBorder(
                                color: PixelTheme.surfaceLight,
                                borderColor: PixelTheme.accent,
                              ),
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    size: 24,
                                    color: PixelTheme.accent,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '+${widget.quest.difficulty.exp}',
                                    style: PixelTheme.pixelText(
                                      fontSize: 10,
                                      color: PixelTheme.accent,
                                    ),
                                  ),
                                  Text(
                                    'EXP',
                                    style: PixelTheme.pixelText(
                                      fontSize: 7,
                                      color: PixelTheme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: PixelTheme.pixelBorder(
                                color: PixelTheme.surfaceLight,
                                borderColor: PixelTheme.gold,
                              ),
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.monetization_on,
                                    size: 24,
                                    color: PixelTheme.gold,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '+${widget.quest.difficulty.gold}',
                                    style: PixelTheme.pixelText(
                                      fontSize: 10,
                                      color: PixelTheme.gold,
                                    ),
                                  ),
                                  Text(
                                    'GOLD',
                                    style: PixelTheme.pixelText(
                                      fontSize: 7,
                                      color: PixelTheme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Dismiss hint
                        Text(
                          'TAP TO CONTINUE',
                          style: PixelTheme.pixelText(
                            fontSize: 7,
                            color: PixelTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
