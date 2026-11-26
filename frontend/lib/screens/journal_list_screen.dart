// lib/screens/journal_list_screen.dart

import 'dart:ui' as ui;
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../core/theme/neo_colors.dart';
import '../core/theme/neo_decorations.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_header.dart';
import '../core/widgets/neo_pill.dart';
import '../models/ai_comment.dart';
import '../models/journal_entry.dart';
import '../models/loading_indicator_item.dart';
import '../providers/journal_provider.dart';
import 'add_journal_screen.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  _JournalScreenState createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.extentAfter < 500) {
      context.read<JournalProvider>().fetchNextPage();
    }
  }

  Future<void> _openAddEntry() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const AddJournalScreen()),
    );
    if (result == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Reflection saved! The Council is synthesizing advice...'),
          backgroundColor: NeoColors.dark,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 75.0),
        child: GestureDetector(
          onTap: _openAddEntry,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: NeoColors.lemon,
              borderRadius: NeoDecorations.radiusPill,
              border: Border.all(color: NeoColors.dark, width: 2.5),
              boxShadow: NeoDecorations.shadow,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.edit_note_rounded, color: NeoColors.dark, size: 22),
                SizedBox(width: 8),
                Text(
                  'Write Reflection',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                    color: NeoColors.dark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Header with branding & profile
            NeoHeader(
              onRefresh: () => context.read<JournalProvider>().fetchInitialTimeline(),
            ),

            // Council of 7 Banner
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
              child: NeoCard(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: NeoColors.lavender,
                                shape: BoxShape.circle,
                                border: Border.all(color: NeoColors.dark, width: 1.8),
                              ),
                              child: const Icon(
                                Icons.groups_rounded,
                                size: 20,
                                color: NeoColors.dark,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Council of 7',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 17,
                                    color: NeoColors.dark,
                                  ),
                                ),
                                Text(
                                  'Reeve, Astor, Sterling, Ritz, Bix, Beau, Dapper + You',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                    color: NeoColors.mutedText,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        NeoPill(
                          label: '+15 XP',
                          backgroundColor: NeoColors.lemon,
                          textColor: NeoColors.dark,
                          borderWidth: 1.5,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Divider(color: NeoColors.dark, thickness: 1.2, height: 16),

                    // Quick Prompt Pills
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          const Text(
                            'PROMPTS: ',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              color: NeoColors.mutedText,
                              letterSpacing: 0.5,
                            ),
                          ),
                          _buildPromptChip('☀ What Went Right Today?', () => _openAddWithPrompt('☀ What Went Right Today?')),
                          const SizedBox(width: 6),
                          _buildPromptChip('🛡 Obstacle Faced', () => _openAddWithPrompt('🛡 Obstacle Faced: ')),
                          const SizedBox(width: 6),
                          _buildPromptChip('🌙 Evening Audit', () => _openAddWithPrompt('🌙 Evening Audit: ')),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 6),

            // Timeline Feed
            Expanded(
              child: Consumer<JournalProvider>(
                builder: (context, provider, child) {
                  if (provider.error != null && provider.timelineItems.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          "Could not load journal:\n${provider.error}",
                          style: const TextStyle(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }
                  if (provider.isLoading && provider.timelineItems.isEmpty) {
                    return const Center(
                      child: CircularProgressIndicator(color: NeoColors.dark),
                    );
                  }
                  if (provider.timelineItems.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: NeoCard(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.auto_stories_rounded, size: 40, color: NeoColors.dark),
                              SizedBox(height: 10),
                              Text(
                                "Your journal is waiting",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 16,
                                  color: NeoColors.dark,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                "Write a reflection to receive real-time feedback from the Council of 7.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: NeoColors.mutedText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 12.0, bottom: 80.0),
                    itemCount: provider.timelineItems.length + (provider.isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= provider.timelineItems.length) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: CircularProgressIndicator(color: NeoColors.dark),
                          ),
                        );
                      }

                      final item = provider.timelineItems[index];
                      if (item is JournalEntry) {
                        return _UserJournalBubble(entry: item);
                      } else if (item is AIComment) {
                        return _AiCommentBubble(comment: item);
                      } else if (item is LoadingIndicatorItem) {
                        return const _AiThinkingBubble();
                      }
                      return const SizedBox.shrink();
                    },
                  );
                },
              ),
            ),

            // Bottom space for floating nav bar
            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }

  void _openAddWithPrompt(String prompt) {
    Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => AddJournalScreen(initialText: '$prompt\n\n'),
      ),
    ).then((result) {
      if (result == true && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Reflection saved! The Council is synthesizing advice...'),
            backgroundColor: NeoColors.dark,
          ),
        );
      }
    });
  }

  Widget _buildPromptChip(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: NeoColors.cardWhite,
          borderRadius: NeoDecorations.radiusPill,
          border: Border.all(color: NeoColors.dark, width: 1.5),
          boxShadow: const [
            BoxShadow(color: NeoColors.dark, offset: Offset(1.5, 1.5), blurRadius: 0),
          ],
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: NeoColors.dark,
          ),
        ),
      ),
    );
  }
}

// User reflection bubble
class _UserJournalBubble extends StatefulWidget {
  final JournalEntry entry;
  const _UserJournalBubble({required this.entry});

  @override
  __UserJournalBubbleState createState() => __UserJournalBubbleState();
}

class __UserJournalBubbleState extends State<_UserJournalBubble> {
  bool _isExpanded = false;
  bool _isExpandable = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textPainter = TextPainter(
          text: TextSpan(
            text: widget.entry.content,
            style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
          ),
          maxLines: 4,
          textDirection: ui.TextDirection.ltr,
        )..layout(maxWidth: constraints.maxWidth * 0.85);

        if (textPainter.didExceedMaxLines && !_isExpandable) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) setState(() => _isExpandable = true);
          });
        }

        return Align(
          alignment: Alignment.centerRight,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.84,
            ),
            margin: const EdgeInsets.symmetric(vertical: 6),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: NeoColors.mint,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: NeoColors.dark, width: 2.2),
              boxShadow: NeoDecorations.shadowSm,
            ),
            child: InkWell(
              onTap: _isExpandable ? () => setState(() => _isExpanded = !_isExpanded) : null,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: NeoColors.dark,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'YOU',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 10,
                            letterSpacing: 0.8,
                            color: NeoColors.lemon,
                          ),
                        ),
                      ),
                      Text(
                        DateFormat('MMM d · h:mm a').format(widget.entry.createdAt.toLocal()),
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: NeoColors.mutedText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.entry.content,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: NeoColors.dark,
                      height: 1.4,
                    ),
                    maxLines: _isExpanded ? null : 4,
                    overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                  ),
                  if (_isExpandable && !_isExpanded)
                    const Padding(
                      padding: EdgeInsets.only(top: 6.0),
                      child: Text(
                        "Read more...",
                        style: TextStyle(
                          color: NeoColors.dark,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// AI comment bubble
class _AiCommentBubble extends StatelessWidget {
  final AIComment comment;
  const _AiCommentBubble({required this.comment});

  static const agentData = {
    'personal_trainer': {
      'icon': Icons.fitness_center_rounded,
      'persona': 'Reeve',
      'role': 'Personal Trainer',
      'color': Color(0xFF10B981),
    },
    'mental_health_professional': {
      'icon': Icons.psychology_rounded,
      'persona': 'Astor',
      'role': 'Mindset Coach',
      'color': Color(0xFF8B5CF6),
    },
    'financial_advisor': {
      'icon': Icons.account_balance_wallet_rounded,
      'persona': 'Sterling',
      'role': 'Financial Advisor',
      'color': Color(0xFFF59E0B),
    },
    'career_coach': {
      'icon': Icons.work_rounded,
      'persona': 'Ritz',
      'role': 'Career Coach',
      'color': Color(0xFF3B82F6),
    },
    'productivity_coach': {
      'icon': Icons.timer_rounded,
      'persona': 'Bix',
      'role': 'Productivity Coach',
      'color': Color(0xFF06B6D4),
    },
    'communication_coach': {
      'icon': Icons.record_voice_over_rounded,
      'persona': 'Beau',
      'role': 'Communication Coach',
      'color': Color(0xFFEC4899),
    },
    'personal_stylist': {
      'icon': Icons.checkroom_rounded,
      'persona': 'Dapper',
      'role': 'Personal Stylist',
      'color': Color(0xFFF43F5E),
    },
  };

  @override
  Widget build(BuildContext context) {
    final meta = agentData[comment.agentName] ?? {
      'icon': Icons.psychology_rounded,
      'persona': 'Advisor',
      'role': 'AI Coach',
      'color': NeoColors.lemon,
    };

    final icon = meta['icon'] as IconData;
    final persona = meta['persona'] as String;
    final role = meta['role'] as String;
    final color = meta['color'] as Color;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Coach avatar badge
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: NeoColors.dark, width: 2.0),
              boxShadow: const [
                BoxShadow(color: NeoColors.dark, offset: Offset(1.5, 1.5), blurRadius: 0),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 10),

          // Comment body card
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: NeoColors.cardWhite,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: NeoColors.dark, width: 2.2),
                boxShadow: NeoDecorations.shadowSm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            persona.toUpperCase(),
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 11,
                              letterSpacing: 0.8,
                              color: NeoColors.dark,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                            decoration: BoxDecoration(
                              color: NeoColors.canvas,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: NeoColors.dark, width: 1.2),
                            ),
                            child: Text(
                              role,
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: NeoColors.dark,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        DateFormat('h:mm a').format(comment.createdAt.toLocal()),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: NeoColors.mutedText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  MarkdownBody(
                    data: comment.commentText,
                    selectable: true,
                    styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
                      p: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: NeoColors.dark,
                        height: 1.45,
                      ),
                      strong: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: NeoColors.dark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// AI Thinking Bubble
class _AiThinkingBubble extends StatelessWidget {
  const _AiThinkingBubble();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 46),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: NeoColors.cardWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: NeoColors.dark, width: 2.0),
          boxShadow: NeoDecorations.shadowSm,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(strokeWidth: 2, color: NeoColors.dark),
            ),
            const SizedBox(width: 10),
            AnimatedTextKit(
              animatedTexts: [
                TyperAnimatedText(
                  'Council is reviewing reflection...',
                  textStyle: const TextStyle(
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                    color: NeoColors.mutedText,
                  ),
                  speed: const Duration(milliseconds: 70),
                ),
              ],
              isRepeatingAnimation: true,
              repeatForever: true,
            ),
          ],
        ),
      ),
    );
  }
}