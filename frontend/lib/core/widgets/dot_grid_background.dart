// lib/core/widgets/dot_grid_background.dart

import 'package:flutter/material.dart';
import '../theme/neo_colors.dart';

class DotGridBackground extends StatelessWidget {
  final Widget child;

  const DotGridBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DotGridPainter(),
      child: child,
    );
  }
}

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = NeoColors.dot
      ..style = PaintingStyle.fill;

    const double spacing = 24.0;
    const double dotRadius = 1.25;

    for (double x = 12.0; x < size.width; x += spacing) {
      for (double y = 12.0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
