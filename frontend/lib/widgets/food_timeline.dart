// lib/widgets/food_timeline.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:collection/collection.dart';

import '../providers/food_timeline_provider.dart';
import '../models/food_log.dart';
import '../screens/trackers/add_food_screen.dart';
import '../core/theme/neo_colors.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_button.dart';
import '../core/widgets/neo_pill.dart';

class FoodTimeline extends StatefulWidget {
  const FoodTimeline({super.key});

  @override
  State<FoodTimeline> createState() => _FoodTimelineState();
}

class _FoodTimelineState extends State<FoodTimeline> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FoodTimelineProvider>(context, listen: false).fetchTodaysFoodLog();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FoodTimelineProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Padding(
            padding: EdgeInsets.all(24.0),
            child: Center(child: CircularProgressIndicator(color: NeoColors.dark)),
          );
        }
        if (provider.foodLogs.isEmpty) {
          return _buildEmptyState(context);
        }

        final groupedLogs = groupBy(provider.foodLogs, (FoodLog log) => log.mealType);
        final mealOrder = ['Breakfast', 'Lunch', 'Dinner', 'Snacks', 'Water'];
        final List<Widget> timelineWidgets = [];

        for (var meal in mealOrder) {
          if (groupedLogs.containsKey(meal)) {
            Color pillColor = NeoColors.cardWhite;
            if (meal == 'Breakfast') pillColor = NeoColors.lemon;
            if (meal == 'Lunch') pillColor = NeoColors.peach;
            if (meal == 'Dinner') pillColor = NeoColors.lavender;
            if (meal == 'Water') pillColor = NeoColors.mint;

            timelineWidgets.add(
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    NeoPill(
                      label: meal.toUpperCase(),
                      backgroundColor: pillColor,
                      textColor: NeoColors.dark,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        height: 2,
                        color: NeoColors.dark.withValues(alpha: 0.15),
                      ),
                    ),
                  ],
                ),
              ),
            );

            timelineWidgets.addAll(
              groupedLogs[meal]!.map((log) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: NeoCard(
                  backgroundColor: NeoColors.cardWhite,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  borderRadius: BorderRadius.circular(14),
                  shadows: const [
                    BoxShadow(color: NeoColors.dark, offset: Offset(2.5, 2.5), blurRadius: 0),
                  ],
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: pillColor,
                          shape: BoxShape.circle,
                          border: Border.all(color: NeoColors.dark, width: 2),
                        ),
                        child: Icon(_getIconForMeal(log.mealType), size: 16, color: NeoColors.dark),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              log.foodName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                                color: NeoColors.dark,
                              ),
                            ),
                            Text(
                              log.mealType,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: NeoColors.mutedText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      NeoPill(
                        label: "${log.calories.toInt()} kcal",
                        backgroundColor: NeoColors.dark,
                        textColor: NeoColors.cardWhite,
                        borderWidth: 1.5,
                      ),
                    ],
                  ),
                ),
              )),
            );
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: timelineWidgets,
        );
      },
    );
  }

  IconData _getIconForMeal(String mealType) {
    switch (mealType.toLowerCase()) {
      case 'breakfast':
        return Icons.wb_sunny_outlined;
      case 'lunch':
        return Icons.lunch_dining_outlined;
      case 'dinner':
        return Icons.dinner_dining_outlined;
      case 'snacks':
        return Icons.cookie_outlined;
      case 'water':
        return Icons.water_drop_outlined;
      default:
        return Icons.fastfood_outlined;
    }
  }

  Widget _buildEmptyState(BuildContext context) {
    return NeoCard(
      backgroundColor: NeoColors.cardWhite,
      child: Center(
        child: Column(
          children: [
            const Icon(Icons.restaurant_outlined, size: 36, color: NeoColors.dark),
            const SizedBox(height: 8),
            const Text(
              "No meals logged yet today",
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 14,
                color: NeoColors.dark,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Track your nutrition to maintain your streak and earn +25 XP.",
              style: TextStyle(fontSize: 12, color: NeoColors.mutedText),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            NeoButton(
              backgroundColor: NeoColors.peach,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddFoodScreen()),
                );
              },
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add, size: 16, color: NeoColors.dark),
                  SizedBox(width: 6),
                  Text("Log Meal (+25 XP)"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}