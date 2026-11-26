// lib/core/widgets/neo_card.dart

import 'package:flutter/material.dart';
import '../theme/neo_colors.dart';
import '../theme/neo_decorations.dart';

class NeoCard extends StatelessWidget {
  final Widget child;
  final Color backgroundColor;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius borderRadius;
  final Border? border;
  final List<BoxShadow>? shadows;
  final VoidCallback? onTap;

  const NeoCard({
    super.key,
    required this.child,
    this.backgroundColor = NeoColors.cardWhite,
    this.padding = const EdgeInsets.all(16.0),
    this.margin,
    this.borderRadius = NeoDecorations.radius,
    this.border,
    this.shadows,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget card = Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: borderRadius,
        border: border ?? NeoDecorations.border,
        boxShadow: shadows ?? NeoDecorations.shadow,
      ),
      child: child,
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: card,
      );
    }

    return card;
  }
}
