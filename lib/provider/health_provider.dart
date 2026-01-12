// lib/providers/health_provider.dart

import 'package:flutter/material.dart';
import '../services/health_service.dart';
import 'package:health/health.dart';

class HealthProvider with ChangeNotifier {
  final HealthService _healthService = HealthService();

  // Loading states
  bool _isLoading = false;
  bool _isAuthorized = false;
  String? _error;

  // Today's data
  int _steps = 0;
  double _heartRate = 0.0;
  double _distance = 0.0;
  double _calories = 0.0;
  double _sleep = 0.0;
  double _weight = 0.0;

  // Weekly steps data
  Map<DateTime, int> _weeklySteps = {};

  // Getters
  bool get isLoading => _isLoading;
  bool get isAuthorized => _isAuthorized;
  String? get error => _error;

  int get steps => _steps;
  double get heartRate => _heartRate;
  double get distance => _distance;
  double get calories => _calories;
  double get sleep => _sleep;
  double get weight => _weight;
  Map<DateTime, int> get weeklySteps => _weeklySteps;

  // Goals
  int get stepsGoal => 10000;
  double get caloriesGoal => 500.0;
  double get distanceGoal => 5.0;
  double get sleepGoal => 8.0;

  // Progress percentages
  double get stepsProgress => _steps / stepsGoal;
  double get caloriesProgress => _calories / caloriesGoal;
  double get distanceProgress => _distance / distanceGoal;
  double get sleepProgress => _sleep / sleepGoal;

  // Initialize and request permissions
  Future<void> initialize() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _isAuthorized = await _healthService.requestAuthorization();

      if (_isAuthorized) {
        await fetchAllData();
      } else {
        _error = 'Health data access not authorized';
      }
    } catch (e) {
      _error = 'Failed to initialize: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch all today's data
  Future<void> fetchAllData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final data = await _healthService.getTodayAllData();

      _steps = data['steps'] ?? 0;
      _heartRate = data['heartRate'] ?? 0.0;
      _distance = data['distance'] ?? 0.0;
      _calories = data['calories'] ?? 0.0;
      _sleep = data['sleep'] ?? 0.0;
      _weight = data['weight'] ?? 0.0;

      // Also fetch weekly steps
      await fetchWeeklySteps();
    } catch (e) {
      _error = 'Failed to fetch data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch weekly steps for chart
  Future<void> fetchWeeklySteps() async {
    try {
      final now = DateTime.now();
      final weekAgo = now.subtract(const Duration(days: 7));

      _weeklySteps = await _healthService.getStepsForDateRange(
        DateTime(weekAgo.year, weekAgo.month, weekAgo.day),
        now,
      );

      notifyListeners();
    } catch (e) {
      print('Error fetching weekly steps: $e');
    }
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchAllData();
  }

  // Get steps for specific date
  Future<int> getStepsForDate(DateTime date) async {
    try {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      final data = await _healthService.getStepsForDateRange(
        startOfDay,
        endOfDay,
      );

      return data[startOfDay] ?? 0;
    } catch (e) {
      print('Error getting steps for date: $e');
      return 0;
    }
  }

  // Format distance in km
  String get formattedDistance => '${_distance.toStringAsFixed(2)} km';

  // Format calories
  String get formattedCalories => '${_calories.toStringAsFixed(0)} kcal';

  // Format sleep hours
  String get formattedSleep => '${_sleep.toStringAsFixed(1)} hrs';

  // Format heart rate
  String get formattedHeartRate => '${_heartRate.toStringAsFixed(0)} bpm';

  // Format weight
  String get formattedWeight => '${_weight.toStringAsFixed(1)} kg';

  // Check if goal is achieved
  bool get isStepsGoalAchieved => _steps >= stepsGoal;
  bool get isCaloriesGoalAchieved => _calories >= caloriesGoal;
  bool get isDistanceGoalAchieved => _distance >= distanceGoal;
  bool get isSleepGoalAchieved => _sleep >= sleepGoal;

  // Get achievement count
  int get achievedGoalsCount {
    int count = 0;
    if (isStepsGoalAchieved) count++;
    if (isCaloriesGoalAchieved) count++;
    if (isDistanceGoalAchieved) count++;
    if (isSleepGoalAchieved) count++;
    return count;
  }

  // Get weekly average steps
  double get weeklyAverageSteps {
    if (_weeklySteps.isEmpty) return 0.0;
    final total = _weeklySteps.values.reduce((a, b) => a + b);
    return total / _weeklySteps.length;
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}