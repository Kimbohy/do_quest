import 'dart:io';
import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';
import '../theme/pixel_theme.dart';

class CustomTitleBar extends StatelessWidget {
  const CustomTitleBar({super.key});

  @override
  Widget build(BuildContext context) {
    // Only show custom title bar on desktop platforms
    if (!Platform.isWindows && !Platform.isLinux && !Platform.isMacOS) {
      return const SizedBox.shrink();
    }

    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: PixelTheme.surface,
        border: Border(bottom: BorderSide(color: PixelTheme.primary, width: 2)),
      ),
      child: Row(
        children: [
          // Draggable area
          Expanded(
            child: GestureDetector(
              onPanStart: (details) {
                windowManager.startDragging();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                color: Colors.transparent,
                child: Row(
                  children: [
                    // App icon
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: PixelTheme.accent,
                        border: Border.all(color: PixelTheme.gold, width: 2),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.shield,
                          size: 16,
                          color: PixelTheme.background,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Title
                    Text(
                      '⚔️ DOQUEST ⚔️',
                      style: PixelTheme.pixelText(
                        fontSize: 10,
                        color: PixelTheme.accent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Window controls
          _WindowButton(
            icon: Icons.remove,
            tooltip: 'Minimize',
            onTap: () => windowManager.minimize(),
          ),
          _WindowButton(
            icon: Icons.crop_square,
            tooltip: 'Maximize',
            onTap: () async {
              if (await windowManager.isMaximized()) {
                windowManager.unmaximize();
              } else {
                windowManager.maximize();
              }
            },
          ),
          _WindowButton(
            icon: Icons.close,
            tooltip: 'Close',
            isClose: true,
            onTap: () => windowManager.close(),
          ),
        ],
      ),
    );
  }
}

class _WindowButton extends StatefulWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool isClose;

  const _WindowButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.isClose = false,
  });

  @override
  State<_WindowButton> createState() => _WindowButtonState();
}

class _WindowButtonState extends State<_WindowButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Tooltip(
        message: widget.tooltip,
        child: GestureDetector(
          onTap: widget.onTap,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _isHovered
                  ? (widget.isClose ? PixelTheme.danger : PixelTheme.primary)
                  : Colors.transparent,
              border: Border(
                left: BorderSide(color: PixelTheme.surfaceLight, width: 2),
              ),
            ),
            child: Icon(
              widget.icon,
              size: 16,
              color: _isHovered
                  ? PixelTheme.textPrimary
                  : PixelTheme.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
