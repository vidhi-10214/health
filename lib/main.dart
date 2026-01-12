import 'package:flutter/material.dart';
import 'package:health/health.dart';
import 'package:healthcare_demo/presentation/home_screen.dart';
import 'package:healthcare_demo/provider/health_provider.dart';
import 'package:provider/provider.dart';

import 'config/theme.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HealthProvider()..initialize(), // Initialize here
      child: MaterialApp(
        title: 'Health Sync',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}

class MyHealthApp extends StatefulWidget {
  const MyHealthApp({super.key});

  @override
  State<MyHealthApp> createState() => _MyHealthAppState();
}

class _MyHealthAppState extends State<MyHealthApp> {
  final Health _health = Health();
  List<HealthDataPoint> _healthDataList = [];
  bool _isAuthorized = false;
  bool _isLoading = false;

  Future<void> _fetchHealthData() async {
    setState(() => _isLoading = true);

    final types = [
      HealthDataType.STEPS,
      HealthDataType.HEART_RATE,
      HealthDataType.SLEEP_ASLEEP,
      HealthDataType.WEIGHT,
      HealthDataType.BODY_MASS_INDEX,
    ];

    final permissions = types.map((e) => HealthDataAccess.READ).toList();

    // Request permissions
    final hasPerm = await _health.requestAuthorization(types, permissions: permissions);
    if (!hasPerm) {
      setState(() {
        _isAuthorized = false;
        _isLoading = false;
      });
      return;
    }

    setState(() => _isAuthorized = true);

    final now = DateTime.now();
    final yesterday = now.subtract(const Duration(days: 1));

    try {
      final healthData = await _health.getHealthDataFromTypes(types: types, startTime: yesterday, endTime: now);
      final deduped = _health.removeDuplicates(healthData);
      setState(() => _healthDataList = deduped);
    } catch (e) {
      debugPrint('Error fetching health data: $e');
    }

    setState(() => _isLoading = false);
  }

  @override
  void initState() {
    super.initState();
    _fetchHealthData();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.tealAccent,
          brightness: Brightness.dark, // 👈 Match brightness here
        ),
        useMaterial3: true,
        cardTheme:  CardThemeData(
          elevation: 4,
          margin: EdgeInsets.all(8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text("My Health App")),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : !_isAuthorized
            ? const Center(child: Text("Authorization required"))
            : ListView.builder(
          itemCount: _healthDataList.length,
          itemBuilder: (context, i) {
            final data = _healthDataList[i];
            return Card(
              child: ListTile(
                title: Text(data.typeString),
                subtitle: Text('${data.value} (${data.unitString})'),
              ),
            );
          },
        ),
      ),
    );
  }
}
