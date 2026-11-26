// lib/widgets/calorie_tracker_header.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/dashboard_provider.dart';
import '../providers/goal_provider.dart';
import '../providers/calorie_provider.dart';
import '../screens/trackers/calorie_tracker_screen.dart';
import '../core/theme/neo_colors.dart';
import '../core/theme/neo_decorations.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_pill.dart';

class CalorieTrackerHeader extends StatelessWidget {
  const CalorieTrackerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = Provider.of<DashboardProvider>(context);
    final goalProvider = Provider.of<GoalProvider>(context);

    final calorieGoal = goalProvider.userGoals?.dailyCalorieGoal ?? 2000;
    final currentCalories = dashboardProvider.todaysCalorieIntake;
    final double percentage = calorieGoal > 0 ? (currentCalories / calorieGoal).clamp(0.0, 1.0) : 0.0;
    final int percentInt = (percentage * 100).toInt();

    return NeoCard(
      backgroundColor: NeoColors.peach,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChangeNotifierProvider(
              create: (context) => CalorieProvider(),
              child: const CalorieTrackerScreen(),
            ),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: NeoColors.cardWhite,
                        shape: BoxShape.circle,
                        border: Border.all(color: NeoColors.dark, width: 2),
                      ),
                      child: const Icon(Icons.restaurant_outlined, size: 18, color: NeoColors.dark),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Nutrition Intake',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: NeoColors.dark,
                            ),
                          ),
                          Text(
                            'Fuel your daily machine',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: NeoColors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              NeoPill(
                label: '$percentInt% Goal',
                backgroundColor: NeoColors.dark,
                textColor: NeoColors.peach,
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Calorie Metric
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${currentCalories.toInt()} kcal',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: NeoColors.dark,
                        height: 1.1,
                      ),
                    ),
                    Text(
                      'Target: $calorieGoal kcal',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: NeoColors.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: NeoColors.cardWhite,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: NeoColors.dark, width: 2),
                ),
                child: const Row(
                  children: [
                    Text(
                      "Breakdown",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                        color: NeoColors.dark,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, size: 14, color: NeoColors.dark),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Progress bar
          Container(
            width: double.infinity,
            height: 10,
            decoration: BoxDecoration(
              color: NeoColors.cardWhite,
              borderRadius: NeoDecorations.radiusPill,
              border: Border.all(color: NeoColors.dark, width: 2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9999),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: percentage,
                child: Container(color: NeoColors.dark),
              ),
            ),
          ),
        ],
      ),
    );
  }
}