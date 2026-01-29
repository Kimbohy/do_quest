import 'package:flutter/material.dart';
import '../theme/pixel_theme.dart';

/// Utility class for displaying user-friendly error messages
class ErrorHandler {
  ErrorHandler._();

  /// Shows a pixel-themed snackbar with an error message
  static void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: PixelTheme.pixelText(fontSize: 8),
        ),
        backgroundColor: PixelTheme.danger,
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// Shows a pixel-themed snackbar with a success message
  static void showSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: PixelTheme.pixelText(fontSize: 8),
        ),
        backgroundColor: PixelTheme.success,
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Shows a pixel-themed snackbar with an info message
  static void showInfo(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: PixelTheme.pixelText(fontSize: 8),
        ),
        backgroundColor: PixelTheme.secondary,
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Logs an error to the console in development mode
  static void logError(String message, [Object? error, StackTrace? stackTrace]) {
    debugPrint('❌ ERROR: $message');
    if (error != null) {
      debugPrint('Details: $error');
    }
    if (stackTrace != null) {
      debugPrint('Stack trace:\n$stackTrace');
    }
  }
}
