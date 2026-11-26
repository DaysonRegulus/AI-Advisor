// lib/core/widgets/floating_neo_nav_bar.dart

import 'package:flutter/material.dart';
import '../theme/neo_colors.dart';

class FloatingNeoNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const FloatingNeoNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 420),
      padding: const EdgeInsets.all(6.0),
      decoration: BoxDecoration(
        color: NeoColors.dark,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: NeoColors.dark, width: 2.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66000000),
            offset: Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(0, Icons.home_rounded, 'Home'),
          _buildNavItem(1, Icons.chat_bubble_rounded, 'Chats'),
          _buildNavItem(2, Icons.menu_book_rounded, 'Journal'),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          decoration: BoxDecoration(
            color: isSelected ? NeoColors.lemon : Colors.transparent,
            borderRadius: BorderRadius.circular(9999),
            border: isSelected
                ? Border.all(color: NeoColors.dark, width: 2.0)
                : Border.all(color: Colors.transparent, width: 2.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isSelected ? NeoColors.dark : Colors.white70,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? NeoColors.dark : Colors.white70,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
