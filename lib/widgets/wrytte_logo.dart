import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class WrytteLogo extends StatelessWidget {
  const WrytteLogo({super.key, this.size = 112});

  final double size;

  @override
  Widget build(BuildContext context) {
    // This is a lightweight, asset-free approximation of the logo in the screenshot.
    // Replace with your real logo asset if you have one.
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: size,
            color: AppTheme.accent,
          ),
          Positioned(
            right: size * 0.12,
            top: size * 0.12,
            child: Transform.rotate(
              angle: -0.45,
              child: Icon(
                Icons.edit_rounded,
                size: size * 0.42,
                color: AppTheme.accent,
              ),
            ),
          ),
          Positioned(
            left: size * 0.28,
            child: Row(
              children: [
                _Dot(color: AppTheme.accent.withOpacity(0.9), size: size * 0.08),
                SizedBox(width: size * 0.08),
                _Dot(color: AppTheme.accent.withOpacity(0.9), size: size * 0.08),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

