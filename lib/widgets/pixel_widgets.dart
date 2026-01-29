import 'package:flutter/material.dart';
import '../theme/pixel_theme.dart';

class PixelButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? color;
  final Color? textColor;
  final IconData? icon;
  final bool isSmall;

  const PixelButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.textColor,
    this.icon,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isSmall ? 12 : 20,
          vertical: isSmall ? 8 : 12,
        ),
        decoration: PixelTheme.pixelBorder(
          color: color ?? PixelTheme.primary,
          borderColor: (color ?? PixelTheme.primary).withValues(alpha: 0.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                color: textColor ?? PixelTheme.textPrimary,
                size: isSmall ? 12 : 16,
              ),
              SizedBox(width: isSmall ? 4 : 8),
            ],
            Text(
              text,
              style: PixelTheme.pixelText(
                fontSize: isSmall ? 8 : 10,
                color: textColor ?? PixelTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PixelCard extends StatelessWidget {
  final Widget child;
  final Color? color;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const PixelCard({
    super.key,
    required this.child,
    this.color,
    this.borderColor,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final container = Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: PixelTheme.pixelBorder(
        color: color,
        borderColor: borderColor ?? PixelTheme.surfaceLight,
      ),
      child: child,
    );

    if (onTap != null) {
      return InkWell(onTap: onTap, child: container);
    }

    return container;
  }
}

class PixelProgressBar extends StatelessWidget {
  final double progress;
  final Color? fillColor;
  final Color? backgroundColor;
  final double height;
  final String? label;

  const PixelProgressBar({
    super.key,
    required this.progress,
    this.fillColor,
    this.backgroundColor,
    this.height = 20,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: PixelTheme.pixelText(fontSize: 8)),
          const SizedBox(height: 4),
        ],
        Container(
          height: height,
          decoration: PixelTheme.pixelBorder(
            color: backgroundColor ?? const Color(0xFF2A2A2A),
            borderColor: PixelTheme.textSecondary,
          ),
          child: Stack(
            children: [
              // Empty/gray background (always visible)
              Container(
                decoration: BoxDecoration(
                  color: backgroundColor ?? const Color(0xFF2A2A2A),
                ),
              ),
              // Filled portion
              FractionallySizedBox(
                widthFactor: progress.clamp(0.0, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: fillColor ?? PixelTheme.accent,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class PixelBadge extends StatelessWidget {
  final String text;
  final Color color;
  final IconData? icon;

  const PixelBadge({
    super.key,
    required this.text,
    required this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: PixelTheme.pixelBorder(
        color: color,
        borderColor: color.withValues(alpha: 0.5),
        borderWidth: 1,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: PixelTheme.textPrimary),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: PixelTheme.pixelText(
              fontSize: 8,
              color: PixelTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class PixelDivider extends StatelessWidget {
  final double height;
  final Color? color;

  const PixelDivider({super.key, this.height = 2, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(height: height, color: color ?? PixelTheme.surfaceLight);
  }
}
