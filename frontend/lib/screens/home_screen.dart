// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/dashboard_provider.dart';
import '../providers/goal_provider.dart';
import '../core/theme/neo_colors.dart';
import '../core/widgets/neo_header.dart';
import '../core/widgets/neo_pill.dart';
import '../widgets/high_performance_hub_card.dart';
import '../widgets/high_leverage_moves_card.dart';
import '../widgets/daily_summary_card.dart';
import '../widgets/xp_progress_bar.dart';
import '../widgets/water_tracker_card.dart';
import '../widgets/weight_tracker_card.dart';
import '../widgets/calorie_tracker_header.dart'; 
import '../widgets/food_timeline.dart';

class HomeScreen extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final VoidCallback? onOpenJournal;

  const HomeScreen({
    super.key,
    required this.onRefresh,
    this.onOpenJournal,
  });

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = Provider.of<DashboardProvider>(context, listen: false);
    if (dashboardProvider.latestWeightLog == null) {
      dashboardProvider.fetchDashboardData();
    }
    
    final goalProvider = Provider.of<GoalProvider>(context, listen: false);
    if (goalProvider.userGoals == null) {
      goalProvider.fetchGoals();
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: NeoColors.dark,
          backgroundColor: NeoColors.lemon,
          onRefresh: onRefresh,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                NeoHeader(onRefresh: onRefresh),
                const SizedBox(height: 12),

                // High-Performance Hub Banner
                const HighPerformanceHubCard(),
                const SizedBox(height: 16),

                // Mastery & Momentum
                const XpProgressBar(),
                const SizedBox(height: 16),

                // High-Leverage Moves (Quick Actions)
                HighLeverageMovesCard(onOpenJournal: onOpenJournal),
                const SizedBox(height: 16),

                // Today's Daily Debrief
                const DailySummaryCard(),
                const SizedBox(height: 24),

                // Core Trackers Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Expanded(
                      child: Text(
                        'Core Trackers',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: NeoColors.dark,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    NeoPill(
                      label: 'Live Accountability',
                      backgroundColor: NeoColors.lemon,
                      textColor: NeoColors.dark,
                      borderWidth: 2.0,
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Water Tracker
                const WaterTrackerCard(),
                const SizedBox(height: 14),

                // Weight Tracker
                const WeightTrackerCard(),
                const SizedBox(height: 14),

                // Calorie Tracker
                const CalorieTrackerHeader(),
                const SizedBox(height: 20),

                // Today's Food Log
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Expanded(
                      child: Text(
                        "Today's Food Log",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: NeoColors.dark,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    NeoPill(
                      label: 'Timeline',
                      backgroundColor: NeoColors.dark,
                      textColor: NeoColors.cardWhite,
                      borderWidth: 1.5,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const FoodTimeline(),

                // Bottom padding to clear floating nav bar
                const SizedBox(height: 110),
              ],
            ),
          ),
        ),
      ),
    );
  }
}