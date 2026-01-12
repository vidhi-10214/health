// lib/config/constants.dart

class AppConstants {
  // App Info
  static const String appName = 'Health Sync';
  static const String appVersion = '1.0.0';

  // Default Goals
  static const int defaultStepsGoal = 10000;
  static const double defaultCaloriesGoal = 500.0;
  static const double defaultDistanceGoal = 5.0;
  static const double defaultSleepGoal = 8.0;

  // Refresh Intervals (in seconds)
  static const int autoRefreshInterval = 300; // 5 minutes
  static const int backgroundSyncInterval = 900; // 15 minutes

  // Chart Settings
  static const int maxChartDataPoints = 7;
  static const double chartBarWidth = 16.0;

  // Animation Durations (in milliseconds)
  static const int shortAnimationDuration = 200;
  static const int mediumAnimationDuration = 300;
  static const int longAnimationDuration = 500;

  // Padding & Spacing
  static const double defaultPadding = 20.0;
  static const double cardPadding = 16.0;
  static const double smallSpacing = 8.0;
  static const double mediumSpacing = 16.0;
  static const double largeSpacing = 24.0;

  // Border Radius
  static const double smallRadius = 8.0;
  static const double mediumRadius = 12.0;
  static const double largeRadius = 16.0;
  static const double extraLargeRadius = 20.0;
}