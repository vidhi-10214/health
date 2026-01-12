// lib/models/health_data_model.dart

class HealthDataModel {
  final int steps;
  final double heartRate;
  final double distance;
  final double calories;
  final double sleep;
  final double weight;
  final DateTime date;

  HealthDataModel({
    required this.steps,
    required this.heartRate,
    required this.distance,
    required this.calories,
    required this.sleep,
    required this.weight,
    required this.date,
  });

  factory HealthDataModel.fromJson(Map<String, dynamic> json) {
    return HealthDataModel(
      steps: json['steps'] ?? 0,
      heartRate: (json['heartRate'] ?? 0.0).toDouble(),
      distance: (json['distance'] ?? 0.0).toDouble(),
      calories: (json['calories'] ?? 0.0).toDouble(),
      sleep: (json['sleep'] ?? 0.0).toDouble(),
      weight: (json['weight'] ?? 0.0).toDouble(),
      date: DateTime.parse(json['date']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'steps': steps,
      'heartRate': heartRate,
      'distance': distance,
      'calories': calories,
      'sleep': sleep,
      'weight': weight,
      'date': date.toIso8601String(),
    };
  }
}