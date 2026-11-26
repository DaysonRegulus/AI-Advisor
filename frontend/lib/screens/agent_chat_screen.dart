// lib/screens/agent_chat_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';
import '../core/theme/neo_colors.dart';
import '../core/theme/neo_decorations.dart';
import '../core/widgets/dot_grid_background.dart';
import '../core/widgets/neo_pill.dart';
import '../providers/chat_provider.dart';
import 'chats_screen.dart';

// The ChatMessage model
class ChatMessage {
  final String text;
  final bool isUser;
  final bool isTypingIndicator;
  final bool isError;
  final bool isJournalComment;
  final String? entryId;
  final String? journalContent;

  ChatMessage({
    required this.text,
    required this.isUser,
    this.isTypingIndicator = false,
    this.isError = false,
    this.isJournalComment = false, 
    this.entryId,
    this.journalContent,
  });
}

class AgentChatScreen extends StatefulWidget {
  final String agentTitle;
  final CoachMetadata? coach;

  const AgentChatScreen({
    super.key,
    required this.agentTitle,
    this.coach,
  });

  @override
  _AgentChatScreenState createState() => _AgentChatScreenState();
}

class _AgentChatScreenState extends State<AgentChatScreen> {
  final TextEditingController _controller = TextEditingController();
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
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      context.read<ChatProvider>().fetchNextPage();
    }
  }

  void _sendMessage([String? text]) {
    final messageText = (text ?? _controller.text).trim();
    if (messageText.isEmpty) return;

    context.read<ChatProvider>().sendMessage(messageText);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final coach = widget.coach;

    return Scaffold(
      backgroundColor: NeoColors.canvas,
      body: DotGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Top Neobrutalist Header Bar
              _buildTopBar(context, coach),

              // Suggestion Pills Row (if coach has ideas)
              if (coach != null && coach.promptIdeas.isNotEmpty)
                _buildPromptSuggestions(coach),

              // Chat Messages Stream
              Expanded(
                child: Consumer<ChatProvider>(
                  builder: (context, provider, child) {
                    if (provider.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(color: NeoColors.dark),
                      );
                    }
                    if (provider.error != null && provider.messages.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Text(
                            "Error: ${provider.error}",
                            style: const TextStyle(
                              color: Colors.redAccent,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      controller: _scrollController,
                      reverse: true,
                      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
                      itemCount: provider.messages.length + (provider.isLoadingMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (provider.isLoadingMore && index == provider.messages.length) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: CircularProgressIndicator(color: NeoColors.dark),
                            ),
                          );
                        }

                        final message = provider.messages[index];
                        return _ChatMessageBubble(
                          message: message,
                          coach: coach,
                        );
                      },
                    );
                  },
                ),
              ),

              // Bottom Input Composer
              _buildInputComposer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, CoachMetadata? coach) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: NeoColors.cardWhite,
        border: const Border(bottom: BorderSide(color: NeoColors.dark, width: 2.5)),
        boxShadow: const [
          BoxShadow(color: NeoColors.dark, offset: Offset(0, 3), blurRadius: 0),
        ],
      ),
      child: Row(
        children: [
          // Tactile Back Button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: NeoColors.canvas,
                borderRadius: NeoDecorations.radiusSm,
                border: Border.all(color: NeoColors.dark, width: 2.0),
              ),
              child: const Icon(Icons.arrow_back_rounded, size: 20, color: NeoColors.dark),
            ),
          ),
          const SizedBox(width: 10),

          // Avatar & Identity
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: coach?.color ?? NeoColors.lemon,
              shape: BoxShape.circle,
              border: Border.all(color: NeoColors.dark, width: 2.0),
            ),
            child: Icon(
              coach?.icon ?? Icons.psychology_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      coach?.persona ?? widget.agentTitle,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                        color: NeoColors.dark,
                      ),
                    ),
                    if (coach != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: NeoColors.lemonLight,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: NeoColors.dark, width: 1.2),
                        ),
                        child: Text(
                          coach.role,
                          style: const TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            color: NeoColors.dark,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  coach?.tagline ?? 'Active Advisor',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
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
            label: '+15 XP',
            backgroundColor: NeoColors.dark,
            textColor: NeoColors.lemon,
            borderWidth: 1.5,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          ),
        ],
      ),
    );
  }

  Widget _buildPromptSuggestions(CoachMetadata coach) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
      decoration: const BoxDecoration(
        color: NeoColors.canvas,
        border: Border(bottom: BorderSide(color: NeoColors.dark, width: 1.5)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const Text(
              'CURIOUS? ',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 10.5,
                color: NeoColors.mutedText,
                letterSpacing: 0.5,
              ),
            ),
            ...coach.promptIdeas.map((idea) => Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: GestureDetector(
                    onTap: () => _sendMessage(idea),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: NeoColors.cardWhite,
                        borderRadius: NeoDecorations.radiusPill,
                        border: Border.all(color: NeoColors.dark, width: 1.8),
                        boxShadow: const [
                          BoxShadow(color: NeoColors.dark, offset: Offset(1.5, 1.5), blurRadius: 0),
                        ],
                      ),
                      child: Text(
                        idea,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: NeoColors.dark,
                        ),
                      ),
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildInputComposer() {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: NeoColors.cardWhite,
        border: const Border(top: BorderSide(color: NeoColors.dark, width: 2.5)),
        boxShadow: const [
          BoxShadow(color: NeoColors.dark, offset: Offset(0, -2), blurRadius: 0),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: NeoColors.canvas,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: NeoColors.dark, width: 2.0),
              ),
              child: TextField(
                controller: _controller,
                style: const TextStyle(fontWeight: FontWeight.w600, color: NeoColors.dark),
                decoration: const InputDecoration(
                  hintText: 'Ask anything (or challenge their advice)...',
                  hintStyle: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: NeoColors.mutedText,
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: InputBorder.none,
                ),
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => _sendMessage(),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: NeoColors.lemon,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: NeoColors.dark, width: 2.0),
                boxShadow: NeoDecorations.shadowSm,
              ),
              child: Row(
                children: const [
                  Text(
                    'Send',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      color: NeoColors.dark,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.send_rounded, size: 16, color: NeoColors.dark),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessageBubble extends StatelessWidget {
  final ChatMessage message;
  final CoachMetadata? coach;

  const _ChatMessageBubble({
    required this.message,
    this.coach,
  });

  @override
  Widget build(BuildContext context) {
    if (message.isTypingIndicator) {
      return Align(
        alignment: Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: NeoColors.cardWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: NeoColors.dark, width: 2.0),
            boxShadow: NeoDecorations.shadowSm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(strokeWidth: 2, color: NeoColors.dark),
              ),
              SizedBox(width: 8),
              Text(
                'Formulating advice...',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                  color: NeoColors.mutedText,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final isUser = message.isUser;
    final alignment = isUser ? Alignment.centerRight : Alignment.centerLeft;
    final bubbleColor = message.isError
        ? const Color(0xFFFFE4E6)
        : isUser
            ? NeoColors.lemon
            : NeoColors.cardWhite;

    return Align(
      alignment: alignment,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.82,
        ),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: NeoColors.dark, width: 2.2),
          boxShadow: NeoDecorations.shadowSm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // If message is from coach, show coach header pill
            if (!isUser) ...[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    (coach?.persona ?? 'ADVISOR').toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 11,
                      letterSpacing: 0.8,
                      color: NeoColors.dark,
                    ),
                  ),
                  if (coach != null) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                      decoration: BoxDecoration(
                        color: NeoColors.canvas,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: NeoColors.dark, width: 1.2),
                      ),
                      child: Text(
                        coach!.role,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: NeoColors.dark,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 6),
            ],

            if (message.isJournalComment)
              _buildJournalComment(context)
            else
              _buildMessageContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageContent(BuildContext context) {
    if (message.isUser) {
      return Text(
        message.text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: NeoColors.dark,
          height: 1.35,
        ),
      );
    }

    return MarkdownBody(
      data: message.text,
      selectable: true,
      styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
        p: const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w500,
          color: NeoColors.dark,
          height: 1.45,
        ),
        strong: const TextStyle(
          fontWeight: FontWeight.w900,
          color: NeoColors.dark,
        ),
        listBullet: const TextStyle(
          fontWeight: FontWeight.w800,
          color: NeoColors.dark,
        ),
      ),
    );
  }

  Widget _buildJournalComment(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: NeoColors.canvas,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: NeoColors.dark, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Regarding your journal entry:',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                  color: NeoColors.mutedText,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                message.journalContent ?? 'Journal reflection snippet',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  color: NeoColors.dark,
                ),
              ),
            ],
          ),
        ),
        _buildMessageContent(context),
      ],
    );
  }
}