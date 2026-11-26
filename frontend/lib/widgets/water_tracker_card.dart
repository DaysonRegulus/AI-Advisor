// lib/widgets/water_tracker_card.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/dashboard_provider.dart';
import '../providers/goal_provider.dart';
import '../providers/user_profile_provider.dart';
import '../providers/refresh_provider.dart';
import '../api/api_service.dart';
import '../screens/trackers/water_log_screen.dart';
import '../locator.dart';
import '../core/theme/neo_colors.dart';
import '../core/theme/neo_decorations.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_button.dart';
import '../core/widgets/neo_pill.dart';

class WaterTrackerCard extends StatelessWidget {
  const WaterTrackerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = Provider.of<DashboardProvider>(context);
    final goalProvider = Provider.of<GoalProvider>(context);

    final waterGoal = goalProvider.userGoals?.dailyWaterGoalMl ?? 2500;
    final currentIntake = dashboardProvider.todaysWaterIntake;
    final double percentage = waterGoal > 0 ? (currentIntake / waterGoal).clamp(0.0, 1.0) : 0.0;
    final int percentInt = (percentage * 100).toInt();

    final apiService = locator<ApiService>();

    return NeoCard(
      backgroundColor: NeoColors.mint,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WaterLogScreen()),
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
                      child: const Icon(Icons.water_drop, size: 18, color: NeoColors.dark),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hydration Tracker',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: NeoColors.dark,
                            ),
                          ),
                          Text(
                            'Tap to inspect history',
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
                textColor: NeoColors.mint,
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Metric + Quick Add Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$currentIntake ml',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: NeoColors.dark,
                        height: 1.1,
                      ),
                    ),
                    Text(
                      'Daily Goal: $waterGoal ml',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: NeoColors.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
              NeoButton(
                backgroundColor: NeoColors.dark,
                textColor: NeoColors.mint,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                onPressed: () async {
                  try {
                    await apiService.logWater(250);
                    if (context.mounted) {
                      context.read<UserProfileProvider>().awardXpForEvent('water_log', 5);
                      context.read<DashboardProvider>().addWater(250);
                      context.read<RefreshProvider>().refreshAllData?.call();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Logged 250ml water! (+5 XP)"),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Error logging water: $e")),
                      );
                    }
                  }
                },
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add, size: 14, color: NeoColors.mint),
                    SizedBox(width: 4),
                    Text('+250 ml (+5 XP)'),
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