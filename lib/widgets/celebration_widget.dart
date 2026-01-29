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

class _CelebrationWidgetState extends State<CelebrationWidget>
    with SingleTickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.3),
      ),
    );

    _confettiController.play();
    _animationController.forward();

    // Auto dismiss after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        _dismiss();
      }
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _dismiss() {
    _animationController.reverse().then((_) {
      if (mounted) {
        widget.onDismiss();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _dismiss,
      child: Container(
        color: Colors.black.withValues(alpha: 0.8),
        child: Stack(
          children: [
            // Confetti
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirection: 1.57, // Down
                blastDirectionality: BlastDirectionality.explosive,
                particleDrag: 0.05,
                emissionFrequency: 0.05,
                numberOfParticles: 30,
                gravity: 0.1,
                colors: const [
                  PixelTheme.primary,
                  PixelTheme.secondary,
                  PixelTheme.accent,
                  PixelTheme.success,
                  PixelTheme.gold,
                ],
              ),
            ),

            // Celebration card
            Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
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
                              style: PixelTheme.pixelText(
                                fontSize: 10,
                              ),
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
