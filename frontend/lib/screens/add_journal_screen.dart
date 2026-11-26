// lib/screens/add_journal_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/neo_colors.dart';
import '../core/theme/neo_decorations.dart';
import '../core/widgets/dot_grid_background.dart';
import '../core/widgets/neo_button.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_pill.dart';
import '../providers/journal_provider.dart';
import '../providers/user_profile_provider.dart';

class AddJournalScreen extends StatefulWidget {
  final String? initialText;

  const AddJournalScreen({super.key, this.initialText});

  @override
  _AddJournalScreenState createState() => _AddJournalScreenState();
}

class _AddJournalScreenState extends State<AddJournalScreen> {
  late final TextEditingController _controller;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applyPrompt(String prompt) {
    setState(() {
      if (_controller.text.trim().isEmpty) {
        _controller.text = '$prompt\n\n';
      } else {
        _controller.text = '${_controller.text}\n\n$prompt\n\n';
      }
      _controller.selection = TextSelection.fromPosition(
        TextPosition(offset: _controller.text.length),
      );
    });
  }

  Future<void> _saveJournalEntry() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Journal entry cannot be empty.')),
      );
      return;
    }

    setState(() { _isSaving = true; });

    final journalProvider = Provider.of<JournalProvider>(context, listen: false);
    final userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);

    try {
      journalProvider.addJournalEntry(text);
      userProfileProvider.awardXpForEvent('journal_entry_added', 15);

      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      setState(() { _isSaving = false; });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: Could not save entry. $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NeoColors.canvas,
      body: DotGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
                decoration: BoxDecoration(
                  color: NeoColors.cardWhite,
                  border: const Border(bottom: BorderSide(color: NeoColors.dark, width: 2.5)),
                  boxShadow: const [
                    BoxShadow(color: NeoColors.dark, offset: Offset(0, 3), blurRadius: 0),
                  ],
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: NeoColors.canvas,
                          borderRadius: NeoDecorations.radiusSm,
                          border: Border.all(color: NeoColors.dark, width: 2.0),
                        ),
                        child: const Icon(Icons.close_rounded, size: 20, color: NeoColors.dark),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Reflective Journal',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                        color: NeoColors.dark,
                      ),
                    ),
                    const Spacer(),
                    NeoPill(
                      label: '+15 XP',
                      backgroundColor: NeoColors.lemon,
                      textColor: NeoColors.dark,
                      borderWidth: 1.5,
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    ),
                  ],
                ),
              ),

              // Prompts & Editor
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Prompt Suggestions Card
                      NeoCard(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  'IDEAS & PROMPTS',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w900,
                                    color: NeoColors.mutedText,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                NeoPill(
                                  label: 'Council Review',
                                  backgroundColor: NeoColors.lavender,
                                  textColor: NeoColors.dark,
                                  borderWidth: 1.2,
                                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _buildPromptButton('☀ Wins & Gratitude', '☀ Wins & Gratitude: What energized me today?'),
                                _buildPromptButton('🛡 Overcoming Obstacle', '🛡 Overcoming Obstacle: What friction did I face?'),
                                _buildPromptButton('🌙 Evening Debrief', '🌙 Evening Debrief: What is my non-negotiable tomorrow?'),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Text Editor Box
                      NeoCard(
                        padding: const EdgeInsets.all(16),
                        child: TextField(
                          controller: _controller,
                          autofocus: true,
                          maxLines: 12,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: NeoColors.dark,
                            height: 1.45,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'What happened today? How are you feeling, what challenges or wins did you experience?',
                            hintStyle: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: NeoColors.mutedText,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Save Button
                      NeoButton(
                        backgroundColor: NeoColors.lemon,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        onPressed: _isSaving ? null : _saveJournalEntry,
                        child: Center(
                          child: _isSaving
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2.5, color: NeoColors.dark),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.bookmark_added_rounded, size: 20, color: NeoColors.dark),
                                    SizedBox(width: 8),
                                    Text(
                                      'Save & Synthesize (+15 XP)',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w900,
                                        color: NeoColors.dark,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromptButton(String label, String fullPrompt) {
    return GestureDetector(
      onTap: () => _applyPrompt(fullPrompt),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: NeoColors.canvas,
          borderRadius: NeoDecorations.radiusPill,
          border: Border.all(color: NeoColors.dark, width: 1.5),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
            color: NeoColors.dark,
          ),
        ),
      ),
    );
  }
}