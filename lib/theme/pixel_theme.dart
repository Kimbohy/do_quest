import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PixelTheme {
  // Retro gaming color palette
  static const Color background = Color(0xFF1a1a2e);
  static const Color surface = Color(0xFF16213e);
  static const Color surfaceLight = Color(0xFF0f3460);
  static const Color primary = Color(0xFFe94560);
  static const Color secondary = Color(0xFF00d4ff);
  static const Color accent = Color(0xFFffd60a);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFA726);
  static const Color danger = Color(0xFFE53935);
  static const Color legendary = Color(0xFF9C27B0);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0BEC5);
  static const Color gold = Color(0xFFFFD700);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: secondary,
        surface: surface,
        error: danger,
      ),
      textTheme: GoogleFonts.pressStart2pTextTheme(
        ThemeData.dark().textTheme.apply(
              bodyColor: textPrimary,
              displayColor: textPrimary,
            ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0), // Sharp edges for pixel style
          side: const BorderSide(color: surfaceLight, width: 2),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.pressStart2p(
          fontSize: 14,
          color: textPrimary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: textPrimary,
          elevation: 8,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
          textStyle: GoogleFonts.pressStart2p(
            fontSize: 10,
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: accent,
        foregroundColor: background,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceLight,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: primary, width: 2),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: surfaceLight, width: 2),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: primary, width: 2),
        ),
        labelStyle: GoogleFonts.pressStart2p(
          fontSize: 10,
          color: textSecondary,
        ),
        hintStyle: GoogleFonts.pressStart2p(
          fontSize: 8,
          color: textSecondary,
        ),
      ),
    );
  }

  // Pixel border decoration
  static BoxDecoration pixelBorder({
    Color? color,
    Color borderColor = surfaceLight,
    double borderWidth = 2,
  }) {
    return BoxDecoration(
      color: color ?? surface,
      border: Border.all(color: borderColor, width: borderWidth),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.5),
          offset: const Offset(4, 4),
          blurRadius: 0,
        ),
      ],
    );
  }

  // 8-bit style text
  static TextStyle pixelText({
    double fontSize = 12,
    Color? color,
    FontWeight fontWeight = FontWeight.normal,
  }) {
    return GoogleFonts.pressStart2p(
      fontSize: fontSize,
      color: color ?? textPrimary,
      fontWeight: fontWeight,
    );
  }
}
