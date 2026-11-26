// lib/widgets/xp_progress_bar.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../providers/user_profile_provider.dart';
import '../core/theme/neo_colors.dart';
import '../core/theme/neo_decorations.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_pill.dart';

class XpProgressBar extends StatelessWidget {
  const XpProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProfileProvider>(
      builder: (context, profileProvider, child) {
        if (profileProvider.isLoading || profileProvider.userProfile == null) {
          return const NeoCard(
            backgroundColor: NeoColors.lemon,
            child: SizedBox(
              height: 180,
              child: Center(
                child: CircularProgressIndicator(color: NeoColors.dark),
              ),
            ),
          );
        }

        final profile = profileProvider.userProfile!;
        final double progressPercent = profile.xpToNextLevel > 0
            ? (profile.xpPoints / profile.xpToNextLevel).clamp(0.0, 1.0)
            : 0.0;

        return NeoCard(
          backgroundColor: NeoColors.lemon,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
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
                          child: const Icon(Icons.emoji_events, size: 18, color: NeoColors.dark),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Mastery & Momentum',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: NeoColors.dark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  NeoPill.xp(profile.xpPoints),
                ],
              ),
              const SizedBox(height: 16),

              // Level Ring + Progress details
              Center(
                child: CircularPercentIndicator(
                  radius: 54.0,
                  lineWidth: 10.0,
                  animation: true,
                  percent: progressPercent,
                  backgroundColor: NeoColors.cardWhite,
                  progressColor: NeoColors.dark,
                  circularStrokeCap: CircularStrokeCap.round,
                  center: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "LEVEL",
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 11.0,
                          color: NeoColors.mutedText,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Text(
                        "${profile.level}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 28.0,
                          color: NeoColors.dark,
                          height: 1.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Linear XP bar
              Container(
                width: double.infinity,
                height: 12,
                decoration: BoxDecoration(
                  color: NeoColors.cardWhite,
                  borderRadius: NeoDecorations.radiusPill,
                  border: Border.all(color: NeoColors.dark, width: 2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(9999),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: progressPercent,
                    child: Container(color: NeoColors.dark),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // XP Status Text & Microcopy
              Center(
                child: Text(
                  "${profile.xpPoints} / ${profile.xpToNextLevel} XP",
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14.0,
                    color: NeoColors.dark,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              const Center(
                child: Text(
                  "Consistent daily actions unlock elite coach wisdom.",
                  style: TextStyle(
                    fontSize: 11.0,
                    fontWeight: FontWeight.w600,
                    color: NeoColors.mutedText,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}