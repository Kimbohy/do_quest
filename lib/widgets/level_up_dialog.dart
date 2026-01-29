import 'package:flutter/material.dart';
import '../theme/pixel_theme.dart';

class LevelUpDialog extends StatefulWidget {
  final int newLevel;
  final VoidCallback onDismiss;

  const LevelUpDialog({
    super.key,
    required this.newLevel,
    required this.onDismiss,
  });

  @override
  State<LevelUpDialog> createState() => _LevelUpDialogState();
}

class _LevelUpDialogState extends State<LevelUpDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

    _rotationAnimation = Tween<double>(begin: 0.0, end: 2.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _controller.forward();

    // Auto dismiss after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        widget.onDismiss();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onDismiss,
      child: Container(
        color: Colors.black.withValues(alpha: 0.85),
        child: Center(
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RotationTransition(
                  turns: _rotationAnimation,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: PixelTheme.accent,
                      border: Border.all(
                        color: PixelTheme.gold,
                        width: 4,
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.shield,
                        size: 80,
                        color: PixelTheme.background,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'LEVEL UP!',
                  style: PixelTheme.pixelText(
                    fontSize: 18,
                    color: PixelTheme.accent,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'LEVEL ${widget.newLevel}',
                  style: PixelTheme.pixelText(
                    fontSize: 24,
                    color: PixelTheme.gold,
                  ),
                ),
                const SizedBox(height: 24),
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
    );
  }
}
