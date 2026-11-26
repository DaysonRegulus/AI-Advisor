// lib/widgets/weight_tracker_card.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/dashboard_provider.dart';
import '../providers/goal_provider.dart';
import '../screens/trackers/weight_log_screen.dart';
import '../core/theme/neo_colors.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_pill.dart';

class WeightTrackerCard extends StatelessWidget {
  const WeightTrackerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = Provider.of<DashboardProvider>(context);
    final goalProvider = Provider.of<GoalProvider>(context);

    final latestWeight = dashboardProvider.latestWeightLog?.weightKg;
    final weightGoal = goalProvider.userGoals?.weightGoalKg;
    final goalType = goalProvider.userGoals?.weightGoalType;

    String progressText = "No goal set";
    if (latestWeight != null && weightGoal != null && goalType != null) {
      double diff = (latestWeight - weightGoal).abs();
      progressText = "${diff.toStringAsFixed(1)} kg from goal";
    }

    return NeoCard(
      backgroundColor: NeoColors.lavender,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WeightLogScreen()),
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
                      child: const Icon(Icons.monitor_weight_outlined, size: 18, color: NeoColors.dark),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Body Weight',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: NeoColors.dark,
                            ),
                          ),
                          Text(
                            'Face the scale, pure honesty',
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
                label: weightGoal != null ? "Target: $weightGoal kg" : "Log Entry",
                backgroundColor: NeoColors.dark,
                textColor: NeoColors.lavender,
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Content Row
          if (latestWeight == null)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: NeoColors.cardWhite,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: NeoColors.dark, width: 2),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle_outline, size: 18, color: NeoColors.dark),
                  SizedBox(width: 8),
                  Text(
                    "Tap to log your first weight (+100 XP)",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: NeoColors.dark,
                    ),
                  ),
                ],
              ),
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${latestWeight.toStringAsFixed(1)} kg',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: NeoColors.dark,
                        height: 1.1,
                      ),
                    ),
                    Text(
                      progressText,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: NeoColors.mutedText,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: NeoColors.cardWhite,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: NeoColors.dark, width: 2),
                  ),
                  child: const Row(
                    children: [
                      Text(
                        "History",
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
        ],
      ),
    );
  }
}