// lib/core/widgets/neo_pill.dart

import 'package:flutter/material.dart';
import '../theme/neo_colors.dart';
import '../theme/neo_decorations.dart';

class NeoPill extends StatelessWidget {
  final String label;
  final Widget? icon;
  final Color backgroundColor;
  final Color textColor;
  final double borderWidth;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const NeoPill({
    super.key,
    required this.label,
    this.icon,
    this.backgroundColor = NeoColors.dark,
    this.textColor = NeoColors.cardWhite,
    this.borderWidth = 2.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
    this.onTap,
  });

  // Convenient constructor for Star XP pill
  factory NeoPill.xp(int xpPoints, {VoidCallback? onTap}) {
    return NeoPill(
      label: '$xpPoints XP',
      icon: const Icon(Icons.star, size: 14, color: NeoColors.lemon),
      backgroundColor: NeoColors.dark,
      textColor: NeoColors.lemon,
      onTap: onTap,
    );
  }

  // Convenient constructor for Rank / Level pill
  factory NeoPill.rank(String rank, {VoidCallback? onTap}) {
    return NeoPill(
      label: rank,
      backgroundColor: NeoColors.lemon,
      textColor: NeoColors.dark,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: NeoDecorations.radiusPill,
        border: Border.all(color: NeoColors.dark, width: borderWidth),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (icon != null) ...[
            icon!,
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w800,
              fontSize: 12,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: content);
    }
    return content;
  }
}
