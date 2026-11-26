// lib/widgets/daily_summary_card.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../providers/daily_summary_provider.dart';
import '../core/theme/neo_colors.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_pill.dart';
import '../core/widgets/neo_button.dart';

class DailySummaryCard extends StatelessWidget {
  const DailySummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<DailySummaryProvider>(
      builder: (context, summaryProvider, child) {
        return NeoCard(
          backgroundColor: NeoColors.cardWhite,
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
                            color: NeoColors.lemon,
                            shape: BoxShape.circle,
                            border: Border.all(color: NeoColors.dark, width: 2),
                          ),
                          child: const Icon(Icons.auto_awesome, size: 18, color: NeoColors.dark),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Your Unfiltered Daily Debrief",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: NeoColors.dark,
                                ),
                              ),
                              Text(
                                "7 AI Coaches Dissecting Your Moves",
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
                  const NeoPill(
                    label: "Live Intelligence",
                    backgroundColor: NeoColors.lemon,
                    textColor: NeoColors.dark,
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Content Area
              if (summaryProvider.isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.0),
                  child: Center(
                    child: CircularProgressIndicator(color: NeoColors.dark),
                  ),
                )
              else if (summaryProvider.error != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: NeoColors.rose,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: NeoColors.dark, width: 2),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: NeoColors.roseDark),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "Failed to load debrief: ${summaryProvider.error}",
                          style: const TextStyle(
                            color: NeoColors.dark,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else if (summaryProvider.summary == null)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: NeoColors.canvas,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: NeoColors.dark, width: 2),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "No summary synthesized yet today.",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: NeoColors.dark,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Tap below to trigger the Master Overseer to synthesize your journals, chats, and tracker logs.",
                        style: TextStyle(
                          fontSize: 12,
                          color: NeoColors.mutedText,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      NeoButton(
                        onPressed: () {
                          summaryProvider.fetchLatestSummary();
                        },
                        backgroundColor: NeoColors.lemon,
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.refresh, size: 16, color: NeoColors.dark),
                            SizedBox(width: 6),
                            Text("Synthesize Now"),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: NeoColors.canvas,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: NeoColors.dark, width: 2),
                  ),
                  child: MarkdownBody(
                    data: summaryProvider.summary!.summaryText,
                    styleSheet: MarkdownStyleSheet(
                      p: const TextStyle(
                        fontSize: 13.5,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                        color: NeoColors.dark,
                      ),
                      h1: const TextStyle(fontWeight: FontWeight.w800, color: NeoColors.dark),
                      h2: const TextStyle(fontWeight: FontWeight.w800, color: NeoColors.dark),
                      h3: const TextStyle(fontWeight: FontWeight.w800, color: NeoColors.dark),
                      strong: const TextStyle(fontWeight: FontWeight.w800, color: NeoColors.dark),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}