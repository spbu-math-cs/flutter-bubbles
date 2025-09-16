import 'package:flutter/material.dart';

/// A circular bubble widget with customizable size and color.
class Bubble extends StatelessWidget {
  final double size;
  final bool isDark;

  const Bubble({super.key, this.size = 50.0, this.isDark = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF7CFFD2).withValues(alpha: 0.8)
            : const Color(0xFFA6D3E8).withValues(alpha: 0.8),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
    );
  }
}

