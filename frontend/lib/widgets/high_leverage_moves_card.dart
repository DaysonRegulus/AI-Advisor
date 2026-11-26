// lib/widgets/high_leverage_moves_card.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/neo_colors.dart';
import '../core/theme/neo_decorations.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_pill.dart';
import '../providers/dashboard_provider.dart';
import '../providers/user_profile_provider.dart';
import '../screens/trackers/add_food_screen.dart';
import '../screens/trackers/weight_log_screen.dart';

class HighLeverageMovesCard extends StatelessWidget {
  final VoidCallback? onOpenJournal;

  const HighLeverageMovesCard({super.key, this.onOpenJournal});

  Widget _buildMoveButton({
    required BuildContext context,
    required Color backgroundColor,
    required IconData icon,
    required String title,
    required String subtitle,
    required String xpPillText,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: NeoDecorations.radiusSm,
          border: Border.all(color: NeoColors.dark, width: 2.0),
          boxShadow: NeoDecorations.shadowSm,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: NeoColors.cardWhite,
                shape: BoxShape.circle,
                border: Border.all(color: NeoColors.dark, width: 1.5),
              ),
              child: Icon(icon, size: 18, color: NeoColors.dark),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      color: NeoColors.dark,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                      color: NeoColors.mutedText,
                    ),
                  ),
                ],
              ),
            ),
            NeoPill(
              label: xpPillText,
              backgroundColor: NeoColors.dark,
              textColor: NeoColors.cardWhite,
              borderWidth: 1.5,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return NeoCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: const [
                    Icon(Icons.bolt, color: NeoColors.dark, size: 22),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'High-Leverage Moves',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                          color: NeoColors.dark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              NeoPill(
                label: 'Instant Dopamine',
                backgroundColor: NeoColors.lemon,
                textColor: NeoColors.dark,
                borderWidth: 1.5,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Log Water (+5 XP)
          _buildMoveButton(
            context: context,
            backgroundColor: NeoColors.mint,
            icon: Icons.water_drop_outlined,
            title: 'Log Water',
            subtitle: 'Gulp 250ml',
            xpPillText: '+5 XP',
            onTap: () {
              context.read<DashboardProvider>().addWater(250);
              context.read<UserProfileProvider>().awardXpForEvent('log_water', 5);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Logged 250ml water (+5 XP)!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),

          // Log Meal (+25 XP)
          _buildMoveButton(
            context: context,
            backgroundColor: NeoColors.peach,
            icon: Icons.restaurant_outlined,
            title: 'Log Meal',
            subtitle: 'Fuel your body',
            xpPillText: '+25 XP',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddFoodScreen()),
              );
            },
          ),

          // Log Weight (+100 XP)
          _buildMoveButton(
            context: context,
            backgroundColor: NeoColors.lavender,
            icon: Icons.monitor_weight_outlined,
            title: 'Log Weight',
            subtitle: 'Face the scale',
            xpPillText: '+100 XP',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const WeightLogScreen()),
              );
            },
          ),

          // Open Journal (+20 XP)
          _buildMoveButton(
            context: context,
            backgroundColor: NeoColors.lemonLight,
            icon: Icons.edit_note_rounded,
            title: 'Open Journal',
            subtitle: 'Unpack your mind',
            xpPillText: '+20 XP',
            onTap: () {
              onOpenJournal?.call();
            },
          ),
        ],
      ),
    );
  }
}
