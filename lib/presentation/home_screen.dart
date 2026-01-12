// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../config/theme.dart';
import '../provider/health_provider.dart';
import '../widget/circular_progress_card.dart';
import '../widget/health_metric_card.dart';
import '../widget/steps_chart_widget.dart';

// lib/screens/home_screen.dart

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<HealthProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading && !provider.isAuthorized) {
              return _buildLoadingScreen();
            }

            if (provider.error != null && !provider.isAuthorized) {
              return _buildErrorScreen(provider);
            }

            return RefreshIndicator(
              onRefresh: () => provider.refreshData(),
              child: CustomScrollView(
                slivers: [
                  _buildAppBar(context, provider),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildGreeting(),
                          const SizedBox(height: 24),
                          _buildGoalsSummary(provider),
                          const SizedBox(height: 24),
                          _buildStepsSection(provider),
                          const SizedBox(height: 24),
                          _buildHealthMetrics(provider),
                          const SizedBox(height: 24),
                          _buildWeeklyChart(provider),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: AppTheme.primaryColor,
          ),
          const SizedBox(height: 20),
          Text(
            'Loading health data...',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorScreen(HealthProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              FontAwesomeIcons.heartCircleExclamation,
              size: 80,
              color: AppTheme.errorColor.withOpacity(0.6),
            ),
            const SizedBox(height: 24),
            const Text(
              'Access Required',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              provider.error ?? 'Please grant health data permissions',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => provider.initialize(),
              icon: const Icon(FontAwesomeIcons.arrowRotateRight),
              label: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, HealthProvider provider) {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      backgroundColor: AppTheme.backgroundColor,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          'Health Sync',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: false,
        titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
      ),
      actions: [
        IconButton(
          onPressed: () => provider.refreshData(),
          icon: Icon(
            provider.isLoading
                ? FontAwesomeIcons.spinner
                : FontAwesomeIcons.arrowsRotate,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildGreeting() {
    final hour = DateTime.now().hour;
    String greeting = 'Good Morning';
    if (hour >= 12 && hour < 17) {
      greeting = 'Good Afternoon';
    } else if (hour >= 17) {
      greeting = 'Good Evening';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          greeting,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Here\'s your health summary',
          style: TextStyle(
            fontSize: 16,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildGoalsSummary(HealthProvider provider) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              FontAwesomeIcons.trophy,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Goals Achieved Today',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${provider.achievedGoalsCount} out of 4',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${((provider.achievedGoalsCount / 4) * 100).toInt()}%',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepsSection(HealthProvider provider) {
    return CircularProgressCard(
      title: 'Steps Today',
      value: provider.steps,
      goal: provider.stepsGoal,
      icon: FontAwesomeIcons.shoePrints,
      color: AppTheme.stepsColor,
      unit: 'steps',
    );
  }

  Widget _buildHealthMetrics(HealthProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Health Metrics',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: HealthMetricCard(
                title: 'Heart Rate',
                value: provider.formattedHeartRate,
                icon: FontAwesomeIcons.heartPulse,
                color: AppTheme.heartRateColor,
                progress: provider.heartRate > 0 ? 0.7 : 0,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: HealthMetricCard(
                title: 'Calories',
                value: provider.formattedCalories,
                icon: FontAwesomeIcons.fire,
                color: AppTheme.caloriesColor,
                progress: provider.caloriesProgress.clamp(0.0, 1.0),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: HealthMetricCard(
                title: 'Distance',
                value: provider.formattedDistance,
                icon: FontAwesomeIcons.route,
                color: AppTheme.distanceColor,
                progress: provider.distanceProgress.clamp(0.0, 1.0),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: HealthMetricCard(
                title: 'Sleep',
                value: provider.formattedSleep,
                icon: FontAwesomeIcons.moon,
                color: AppTheme.sleepColor,
                progress: provider.sleepProgress.clamp(0.0, 1.0),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWeeklyChart(HealthProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Weekly Activity',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        StepsChartWidget(
          weeklySteps: provider.weeklySteps,
          goal: provider.stepsGoal,
        ),
      ],
    );
  }
}