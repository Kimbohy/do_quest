/// Application-wide constants
class AppConstants {
  // Prevent instantiation
  AppConstants._();

  /// App metadata
  static const String appName = 'DoQuest';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Turn your tasks into epic quests!';

  /// Gameplay constants
  static const int maxLevel = 100;
  static const int baseExpPerLevel = 100;
  
  /// Animation durations
  static const Duration celebrationDuration = Duration(seconds: 3);
  static const Duration levelUpDuration = Duration(seconds: 2);
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  
  /// Storage keys
  static const String questsStorageKey = 'quests';
  static const String statsStorageKey = 'player_stats';
  
  /// UI constants
  static const double pixelBorderWidth = 2.0;
  static const double cardPadding = 16.0;
  static const double screenPadding = 16.0;
  
  /// Font sizes
  static const double fontSizeSmall = 7.0;
  static const double fontSizeMedium = 10.0;
  static const double fontSizeLarge = 14.0;
  static const double fontSizeXLarge = 18.0;
}
