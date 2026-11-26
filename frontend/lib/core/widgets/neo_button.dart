// lib/core/widgets/neo_button.dart

import 'package:flutter/material.dart';
import '../theme/neo_colors.dart';
import '../theme/neo_decorations.dart';

class NeoButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final double borderWidth;
  final double shadowOffset;

  const NeoButton({
    super.key,
    required this.child,
    this.onPressed,
    this.backgroundColor = NeoColors.lemon,
    this.textColor = NeoColors.dark,
    this.padding = const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
    this.borderRadius = NeoDecorations.radiusSm,
    this.borderWidth = 2.5,
    this.shadowOffset = 4.0,
  });

  @override
  State<NeoButton> createState() => _NeoButtonState();
}

class _NeoButtonState extends State<NeoButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final currentOffset = _isPressed ? widget.shadowOffset / 2 : widget.shadowOffset;
    final translation = _isPressed ? const Offset(2, 2) : Offset.zero;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed?.call();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: Transform.translate(
        offset: translation,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 60),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: widget.onPressed == null
                ? NeoColors.mutedText.withValues(alpha: 0.3)
                : widget.backgroundColor,
            borderRadius: widget.borderRadius,
            border: Border.all(color: NeoColors.dark, width: widget.borderWidth),
            boxShadow: [
              BoxShadow(
                color: NeoColors.dark,
                offset: Offset(currentOffset, currentOffset),
                blurRadius: 0,
              ),
            ],
          ),
          child: DefaultTextStyle(
            style: TextStyle(
              color: widget.textColor,
              fontWeight: FontWeight.w800,
              fontSize: 14,
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
