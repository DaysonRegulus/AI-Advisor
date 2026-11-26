// lib/core/widgets/neo_header.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/neo_colors.dart';
import '../theme/neo_decorations.dart';
import '../widgets/neo_pill.dart';
import '../../providers/user_profile_provider.dart';
import '../../providers/daily_summary_provider.dart';
import '../../features/authentication/providers/auth_provider.dart';

class NeoHeader extends StatelessWidget {
  final VoidCallback? onRefresh;

  const NeoHeader({super.key, this.onRefresh});

  void _showUserMenu(BuildContext context) {
    final userProfile = context.read<UserProfileProvider>().userProfile;
    final username = userProfile?.username ?? 'Explorer';

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: NeoColors.canvas,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: const Border(
            top: BorderSide(color: NeoColors.dark, width: 2.5),
            left: BorderSide(color: NeoColors.dark, width: 2.5),
            right: BorderSide(color: NeoColors.dark, width: 2.5),
          ),
          boxShadow: NeoDecorations.shadowLg,
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: NeoColors.lemon,
                          shape: BoxShape.circle,
                          border: Border.all(color: NeoColors.dark, width: 2),
                        ),
                        child: const Icon(Icons.person, color: NeoColors.dark, size: 26),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            username,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                              color: NeoColors.dark,
                            ),
                          ),
                          Text(
                            'Level ${userProfile?.level ?? 1} · ${userProfile?.xpPoints ?? 0} XP',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                              color: NeoColors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: NeoColors.dark),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const Divider(color: NeoColors.dark, thickness: 1.5, height: 28),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.refresh, color: NeoColors.dark),
                title: const Text(
                  'Refresh Daily Debrief',
                  style: TextStyle(fontWeight: FontWeight.w700, color: NeoColors.dark),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  context.read<DailySummaryProvider>().fetchLatestSummary();
                  onRefresh?.call();
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.star, color: Color(0xFFD97706)),
                title: const Text(
                  'Award 15 XP (Test)',
                  style: TextStyle(fontWeight: FontWeight.w700, color: NeoColors.dark),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  context.read<UserProfileProvider>().awardXpForEvent('manual_test_button', 15);
                },
              ),
              const Divider(color: NeoColors.dark, thickness: 1.5, height: 20),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text(
                  'Sign Out',
                  style: TextStyle(fontWeight: FontWeight.w800, color: Colors.redAccent),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  context.read<AuthProvider>().logout();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<UserProfileProvider>().userProfile;
    final xp = profile?.xpPoints ?? 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        children: [
          // Left: App Logo & Title
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981),
                    shape: BoxShape.circle,
                    border: Border.all(color: NeoColors.dark, width: 2.0),
                  ),
                  child: const Icon(
                    Icons.forest_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        'Clarity AI',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 17,
                          height: 1.1,
                          color: NeoColors.dark,
                        ),
                      ),
                      Text(
                        '7 ELITE COACHES',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 9,
                          letterSpacing: 0.8,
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

          // Right: XP chip & Profile avatar
          NeoPill.xp(
            xp,
            onTap: () => _showUserMenu(context),
          ),
          const SizedBox(width: 6),
          InkWell(
            onTap: () => _showUserMenu(context),
            borderRadius: BorderRadius.circular(9999),
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: NeoColors.cardWhite,
                shape: BoxShape.circle,
                border: Border.all(color: NeoColors.dark, width: 2.0),
              ),
              child: const Icon(
                Icons.person_outline,
                size: 18,
                color: NeoColors.dark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
