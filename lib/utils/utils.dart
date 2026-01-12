// lib/utils/formatters.dart

import 'package:intl/intl.dart';

class Formatters {
  // Format steps with comma separator
  static String formatSteps(int steps) {
    return NumberFormat('#,###').format(steps);
  }

  // Format distance in km
  static String formatDistance(double distance) {
    return '${distance.toStringAsFixed(2)} km';
  }

  // Format calories
  static String formatCalories(double calories) {
    return '${calories.toStringAsFixed(0)} kcal';
  }

  // Format sleep hours
  static String formatSleep(double hours) {
    final hour = hours.floor();
    final minutes = ((hours - hour) * 60).round();
    if (minutes > 0) {
      return '${hour}h ${minutes}m';
    }
    return '${hour}h';
  }

  // Format heart rate
  static String formatHeartRate(double bpm) {
    return '${bpm.toStringAsFixed(0)} bpm';
  }

  // Format weight
  static String formatWeight(double weight) {
    return '${weight.toStringAsFixed(1)} kg';
  }

  // Format date
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  // Format time
  static String formatTime(DateTime time) {
    return DateFormat('hh:mm a').format(time);
  }

  // Format date time
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('MMM dd, yyyy - hh:mm a').format(dateTime);
  }

  // Get day name
  static String getDayName(DateTime date) {
    return DateFormat('EEEE').format(date);
  }

  // Get short day name
  static String getShortDayName(DateTime date) {
    return DateFormat('E').format(date);
  }

  // Get greeting based on time
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  // Calculate percentage
  static String formatPercentage(double value, double total) {
    if (total == 0) return '0%';
    final percentage = (value / total * 100).clamp(0, 100);
    return '${percentage.toStringAsFixed(0)}%';
  }

  // Format large numbers (e.g., 10000 -> 10k)
  static String formatLargeNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}k';
    }
    return number.toString();
  }
}