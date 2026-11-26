// lib/screens/chats_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/neo_colors.dart';
import '../core/theme/neo_decorations.dart';
import '../core/widgets/neo_card.dart';
import '../core/widgets/neo_header.dart';
import '../core/widgets/neo_pill.dart';
import '../providers/chat_provider.dart';
import 'agent_chat_screen.dart';

class CoachMetadata {
  final String id; // Matches backend agent_name
  final String persona;
  final String role;
  final String tagline;
  final IconData icon;
  final Color color;
  final List<String> promptIdeas;
  final String category;

  const CoachMetadata({
    required this.id,
    required this.persona,
    required this.role,
    required this.tagline,
    required this.icon,
    required this.color,
    required this.promptIdeas,
    required this.category,
  });
}

class ChatsScreen extends StatefulWidget {
  final Future<void> Function() onRefresh;
  const ChatsScreen({super.key, required this.onRefresh});

  // 7 Elite AI Advisors
  static const List<CoachMetadata> coaches = [
    CoachMetadata(
      id: 'personal_trainer',
      persona: 'Reeve',
      role: 'Personal Trainer',
      tagline: 'Form, Fuel & Relentless Energy',
      icon: Icons.fitness_center_rounded,
      color: Color(0xFF10B981),
      category: 'Body & Mind',
      promptIdeas: [
        'Brutal 20-min fat burn routine',
        'Fix my 3 PM energy crash',
        'What to eat when craving sugar',
      ],
    ),
    CoachMetadata(
      id: 'mental_health_professional',
      persona: 'Astor',
      role: 'Mindset Coach',
      tagline: 'Clarity, Resilience & Calm Focus',
      icon: Icons.psychology_rounded,
      color: Color(0xFF8B5CF6),
      category: 'Body & Mind',
      promptIdeas: [
        '2-Min Mindfulness Reset',
        'Unpack Stress & Overwhelm',
        'Reframe a Frustrating Moment',
      ],
    ),
    CoachMetadata(
      id: 'financial_advisor',
      persona: 'Sterling',
      role: 'Financial Advisor',
      tagline: 'Wealth Architecture & Discipline',
      icon: Icons.account_balance_wallet_rounded,
      color: Color(0xFFF59E0B),
      category: 'Career & Money',
      promptIdeas: [
        'Where is my money leaking this month?',
        'Evaluate a big impulse purchase',
        'Rule of thumb for investing',
      ],
    ),
    CoachMetadata(
      id: 'career_coach',
      persona: 'Ritz',
      role: 'Career Coach',
      tagline: 'High-Stakes Trajectory & Leverage',
      icon: Icons.work_rounded,
      color: Color(0xFF3B82F6),
      category: 'Career & Money',
      promptIdeas: [
        'Prep for a salary renegotiation',
        'Audit my daily high-impact tasks',
        'How to manage up with leadership',
      ],
    ),
    CoachMetadata(
      id: 'productivity_coach',
      persona: 'Bix',
      role: 'Productivity Coach',
      tagline: 'Ruthless Execution & Deep Work',
      icon: Icons.timer_rounded,
      color: Color(0xFF06B6D4),
      category: 'Career & Money',
      promptIdeas: [
        'Set up a 90-min deep work block',
        'Kill procrastination on tough tasks',
        'Design my perfect evening routine',
      ],
    ),
    CoachMetadata(
      id: 'communication_coach',
      persona: 'Beau',
      role: 'Communication Coach',
      tagline: 'Charisma, Precision & Presence',
      icon: Icons.record_voice_over_rounded,
      color: Color(0xFFEC4899),
      category: 'Body & Mind',
      promptIdeas: [
        'Rephrase this email with authority',
        'How to deliver candid feedback',
        'Sound confident in presentations',
      ],
    ),
    CoachMetadata(
      id: 'personal_stylist',
      persona: 'Dapper',
      role: 'Personal Stylist',
      tagline: 'Aesthetic Confidence & Sharp Presence',
      icon: Icons.checkroom_rounded,
      color: Color(0xFFF43F5E),
      category: 'Body & Mind',
      promptIdeas: [
        'Build a clean capsule wardrobe',
        'What shoes match my daily outfits?',
        'Color palette that works for me',
      ],
    ),
  ];

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final filteredCoaches = _selectedCategory == 'All'
        ? ChatsScreen.coaches
        : ChatsScreen.coaches.where((c) => c.category == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: NeoColors.dark,
          backgroundColor: NeoColors.lemon,
          onRefresh: widget.onRefresh,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              NeoHeader(onRefresh: widget.onRefresh),
              const SizedBox(height: 12),

              // AI Coaches Header Card
              NeoCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Expanded(
                          child: Text(
                            '7 AI Advisors',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: NeoColors.dark,
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        NeoPill(
                          label: 'Always On',
                          backgroundColor: NeoColors.lemon,
                          textColor: NeoColors.dark,
                          borderWidth: 2.0,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Select any domain specialist for real-time tactical guidance.',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: NeoColors.mutedText,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Filter Pills
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterPill('All', 'All Advisors'),
                          const SizedBox(width: 8),
                          _buildFilterPill('Body & Mind', 'Body & Mind'),
                          const SizedBox(width: 8),
                          _buildFilterPill('Career & Money', 'Career & Money'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Coaches List
              ...filteredCoaches.map((coach) => Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: _buildCoachCard(context, coach),
                  )),

              const SizedBox(height: 110),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterPill(String categoryKey, String label) {
    final isSelected = _selectedCategory == categoryKey;
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = categoryKey),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? NeoColors.lemon : NeoColors.cardWhite,
          borderRadius: NeoDecorations.radiusPill,
          border: Border.all(color: NeoColors.dark, width: 2.0),
          boxShadow: isSelected ? NeoDecorations.shadowSm : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: NeoColors.dark,
            fontWeight: isSelected ? FontWeight.w900 : FontWeight.w700,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildCoachCard(BuildContext context, CoachMetadata coach) {
    return NeoCard(
      padding: const EdgeInsets.all(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChangeNotifierProvider(
              create: (_) => ChatProvider(agentName: coach.id),
              child: AgentChatScreen(
                agentTitle: '${coach.persona} · ${coach.role}',
                coach: coach,
              ),
            ),
          ),
        );
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Coach Avatar with persona initial and domain color
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: coach.color,
              shape: BoxShape.circle,
              border: Border.all(color: NeoColors.dark, width: 2.2),
              boxShadow: NeoDecorations.shadowSm,
            ),
            child: Icon(coach.icon, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),

          // Name, Role, Tagline
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      coach.persona,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                        color: NeoColors.dark,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: NeoColors.canvas,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: NeoColors.dark, width: 1.5),
                        ),
                        child: Text(
                          coach.role,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: NeoColors.dark,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  coach.tagline,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: NeoColors.mutedText,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),
          // XP Chip
          NeoPill(
            label: '+15 XP',
            backgroundColor: NeoColors.cardWhite,
            textColor: NeoColors.dark,
            borderWidth: 1.5,
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
          ),
        ],
      ),
    );
  }
}