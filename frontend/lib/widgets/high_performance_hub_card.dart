// lib/widgets/high_performance_hub_card.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/neo_colors.dart';
import '../core/theme/neo_decorations.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_pill.dart';
import '../providers/user_profile_provider.dart';
import '../providers/goal_provider.dart';

class HighPerformanceHubCard extends StatelessWidget {
  const HighPerformanceHubCard({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfile = context.watch<UserProfileProvider>().userProfile;
    final username = userProfile?.username ?? 'Focused Striver';
    final goals = context.watch<GoalProvider>().userGoals;

    return NeoCard(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top pill badge
          NeoPill(
            label: '✨ High-Performance Hub',
            backgroundColor: NeoColors.lemonLight,
            textColor: NeoColors.dark,
            borderWidth: 2.0,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          ),
          const SizedBox(height: 12),

          // Main Headline
          Text(
            'Ready to outwork yesterday, $username?',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              height: 1.2,
              color: NeoColors.dark,
            ),
          ),
          const SizedBox(height: 6),

          // Subtitle
          const Text(
            '7 specialized AI advisors are tracking your moves today. Make every decision count.',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: NeoColors.mutedText,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),

          // Two mini metric cards in a row
          Row(
            children: [
              // Unbroken streak card
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: NeoColors.canvas,
                    borderRadius: NeoDecorations.radiusSm,
                    border: Border.all(color: NeoColors.dark, width: 2.0),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: NeoColors.lemon,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: NeoColors.dark, width: 1.5),
                        ),
                        child: const Icon(
                          Icons.local_fire_department_rounded,
                          color: Color(0xFFD97706),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'UNBROKEN STREAK',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: NeoColors.mutedText,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              '4 Days Strong',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: NeoColors.dark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Non-negotiables / Goals card
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: NeoColors.canvas,
                    borderRadius: NeoDecorations.radiusSm,
                    border: Border.all(color: NeoColors.dark, width: 2.0),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: NeoColors.mint,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: NeoColors.dark, width: 1.5),
                        ),
                        child: const Icon(
                          Icons.track_changes_rounded,
                          color: Color(0xFF059669),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'NON-NEGOTIABLES',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: NeoColors.mutedText,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              goals != null ? 'Goals Set' : '3 of 4 Locked',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: NeoColors.dark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
