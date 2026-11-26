// lib/core/theme/neo_decorations.dart

import 'package:flutter/material.dart';
import 'neo_colors.dart';

class NeoDecorations {
  // Borders
  static final Border border = Border.all(color: NeoColors.dark, width: 2.5);
  static final Border borderSm = Border.all(color: NeoColors.dark, width: 2.0);
  static final Border borderThick = Border.all(color: NeoColors.dark, width: 3.0);

  // Hard offset drop shadows (zero blur)
  static const List<BoxShadow> shadow = [
    BoxShadow(color: NeoColors.dark, offset: Offset(4, 4), blurRadius: 0),
  ];

  static const List<BoxShadow> shadowSm = [
    BoxShadow(color: NeoColors.dark, offset: Offset(2.5, 2.5), blurRadius: 0),
  ];

  static const List<BoxShadow> shadowLg = [
    BoxShadow(color: NeoColors.dark, offset: Offset(6, 6), blurRadius: 0),
  ];

  static const List<BoxShadow> shadowPressed = [
    BoxShadow(color: NeoColors.dark, offset: Offset(1.5, 1.5), blurRadius: 0),
  ];

  // Radii
  static const BorderRadius radius = BorderRadius.all(Radius.circular(20));
  static const BorderRadius radiusSm = BorderRadius.all(Radius.circular(12));
  static const BorderRadius radiusMd = BorderRadius.all(Radius.circular(16));
  static const BorderRadius radiusPill = BorderRadius.all(Radius.circular(9999));

  // Pre-built box decoration helper
  static BoxDecoration box({
    Color backgroundColor = NeoColors.cardWhite,
    BorderRadius borderRadius = radius,
    List<BoxShadow> shadows = shadow,
    Border? customBorder,
  }) {
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: borderRadius,
      border: customBorder ?? border,
      boxShadow: shadows,
    );
  }
}
