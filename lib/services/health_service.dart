// lib/services/health_service.dart

import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';

class HealthService {
  static final HealthService _instance = HealthService._internal();
  factory HealthService() => _instance;
  HealthService._internal();

  final Health _health = Health();
  bool _isAuthorized = false;

  // Health data types we want to access
  static final List<HealthDataType> types = [
    HealthDataType.STEPS,
    HealthDataType.HEART_RATE,
    HealthDataType.DISTANCE_DELTA,
    HealthDataType.ACTIVE_ENERGY_BURNED,
    HealthDataType.SLEEP_ASLEEP,
    HealthDataType.WEIGHT,
    HealthDataType.HEIGHT,
    HealthDataType.BLOOD_OXYGEN,
    HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
    HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
    HealthDataType.BLOOD_GLUCOSE,
    HealthDataType.WATER,
    HealthDataType.WORKOUT,
  ];

  // Request permissions
  Future<bool> requestAuthorization() async {
    try {
      // Request activity recognition permission for Android
      if (await Permission.activityRecognition.isDenied) {
        await Permission.activityRecognition.request();
      }

      // Request health data permissions
      _isAuthorized = await _health.requestAuthorization(
        types,
        permissions: types.map((e) => HealthDataAccess.READ).toList(),
      );

      _isAuthorized = await Permission.activityRecognition.isGranted;

      return _isAuthorized;
    } catch (e) {
      print('Error requesting authorization: $e');
      return false;
    }
  }

  // Check if authorized
  bool get isAuthorized => _isAuthorized;

  // Get health data for a specific type and time range
  Future<List<HealthDataPoint>> getHealthData(
      HealthDataType type,
      DateTime startDate,
      DateTime endDate,
      ) async {
    try {
      List<HealthDataPoint> healthData = await _health.getHealthDataFromTypes(
        types: [type],
        startTime: startDate,
        endTime: endDate,
      );
      return healthData;
    } catch (e) {
      print('Error fetching health data: $e');
      return [];
    }
  }

  // Get steps for today
  Future<int> getTodaySteps() async {
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      List<HealthDataPoint> healthData = await getHealthData(
        HealthDataType.STEPS,
        midnight,
        now,
      );

      int totalSteps = 0;
      for (var point in healthData) {
        if (point.value is NumericHealthValue) {
          totalSteps += (point.value as NumericHealthValue).numericValue.toInt();
        }
      }

      return totalSteps;
    } catch (e) {
      print('Error getting today steps: $e');
      return 0;
    }
  }

  // Get steps for a date range
  Future<Map<DateTime, int>> getStepsForDateRange(
      DateTime startDate,
      DateTime endDate,
      ) async {
    try {
      List<HealthDataPoint> healthData = await getHealthData(
        HealthDataType.STEPS,
        startDate,
        endDate,
      );

      Map<DateTime, int> stepsPerDay = {};

      for (var point in healthData) {
        if (point.value is NumericHealthValue) {
          final date = DateTime(
            point.dateFrom.year,
            point.dateFrom.month,
            point.dateFrom.day,
          );
          final steps = (point.value as NumericHealthValue).numericValue.toInt();
          stepsPerDay[date] = (stepsPerDay[date] ?? 0) + steps;
        }
      }

      return stepsPerDay;
    } catch (e) {
      print('Error getting steps for date range: $e');
      return {};
    }
  }

  // Get average heart rate for today
  Future<double> getTodayAverageHeartRate() async {
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      List<HealthDataPoint> healthData = await getHealthData(
        HealthDataType.HEART_RATE,
        midnight,
        now,
      );

      if (healthData.isEmpty) return 0.0;

      double total = 0;
      int count = 0;

      for (var point in healthData) {
        if (point.value is NumericHealthValue) {
          total += (point.value as NumericHealthValue).numericValue;
          count++;
        }
      }

      return count > 0 ? total / count : 0.0;
    } catch (e) {
      print('Error getting heart rate: $e');
      return 0.0;
    }
  }

  // Get distance for today (in meters)
  Future<double> getTodayDistance() async {
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      List<HealthDataPoint> healthData = await getHealthData(
        HealthDataType.DISTANCE_DELTA,
        midnight,
        now,
      );

      double totalDistance = 0;
      for (var point in healthData) {
        if (point.value is NumericHealthValue) {
          totalDistance += (point.value as NumericHealthValue).numericValue;
        }
      }

      return totalDistance;
    } catch (e) {
      print('Error getting distance: $e');
      return 0.0;
    }
  }

  // Get calories burned today
  Future<double> getTodayCalories() async {
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      List<HealthDataPoint> healthData = await getHealthData(
        HealthDataType.ACTIVE_ENERGY_BURNED,
        midnight,
        now,
      );

      double totalCalories = 0;
      for (var point in healthData) {
        if (point.value is NumericHealthValue) {
          totalCalories += (point.value as NumericHealthValue).numericValue;
        }
      }

      return totalCalories;
    } catch (e) {
      print('Error getting calories: $e');
      return 0.0;
    }
  }

  // Get sleep hours for last night
  Future<double> getLastNightSleep() async {
    try {
      final now = DateTime.now();
      final yesterday = now.subtract(const Duration(days: 1));
      final sleepStart = DateTime(yesterday.year, yesterday.month, yesterday.day, 20, 0);
      final sleepEnd = DateTime(now.year, now.month, now.day, 12, 0);

      List<HealthDataPoint> healthData = await getHealthData(
        HealthDataType.SLEEP_ASLEEP,
        sleepStart,
        sleepEnd,
      );

      double totalSleepMinutes = 0;
      for (var point in healthData) {
        if (point.value is NumericHealthValue) {
          totalSleepMinutes += (point.value as NumericHealthValue).numericValue;
        }
      }

      return totalSleepMinutes / 60; // Convert to hours
    } catch (e) {
      print('Error getting sleep: $e');
      return 0.0;
    }
  }

  // Get latest weight
  Future<num> getLatestWeight() async {
    try {
      final now = DateTime.now();
      final lastMonth = now.subtract(const Duration(days: 30));

      List<HealthDataPoint> healthData = await getHealthData(
        HealthDataType.WEIGHT,
        lastMonth,
        now,
      );

      if (healthData.isEmpty) return 0.0;

      // Sort by date and get the latest
      healthData.sort((a, b) => b.dateFrom.compareTo(a.dateFrom));

      if (healthData.first.value is NumericHealthValue) {
        return (healthData.first.value as NumericHealthValue).numericValue;
      }

      return 0.0;
    } catch (e) {
      print('Error getting weight: $e');
      return 0.0;
    }
  }

  // Get all today's data at once
  Future<Map<String, dynamic>> getTodayAllData() async {
    try {
      final steps = await getTodaySteps();
      final heartRate = await getTodayAverageHeartRate();
      final distance = await getTodayDistance();
      final calories = await getTodayCalories();
      final sleep = await getLastNightSleep();
      final weight = await getLatestWeight();

      return {
        'steps': steps,
        'heartRate': heartRate,
        'distance': distance / 1000, // Convert to km
        'calories': calories,
        'sleep': sleep,
        'weight': weight,
      };
    } catch (e) {
      print('Error getting all data: $e');
      return {
        'steps': 0,
        'heartRate': 0.0,
        'distance': 0.0,
        'calories': 0.0,
        'sleep': 0.0,
        'weight': 0.0,
      };
    }
  }
}