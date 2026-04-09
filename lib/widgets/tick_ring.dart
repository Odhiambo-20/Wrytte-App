import 'dart:math' as math;

import 'package:flutter/material.dart';

class TickRing extends StatelessWidget {
  const TickRing({
    super.key,
    required this.size,
    this.tickCount = 60,
    this.tickColor = const Color(0xFFB9C0C8),
    this.tickWidth = 4,
    this.tickLength = 14,
    this.gap = 8,
    this.child,
  });

  final double size;
  final int tickCount;
  final Color tickColor;
  final double tickWidth;
  final double tickLength;
  final double gap;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _TickRingPainter(
          tickCount: tickCount,
          tickColor: tickColor,
          tickWidth: tickWidth,
          tickLength: tickLength,
          gap: gap,
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _TickRingPainter extends CustomPainter {
  _TickRingPainter({
    required this.tickCount,
    required this.tickColor,
    required this.tickWidth,
    required this.tickLength,
    required this.gap,
  });

  final int tickCount;
  final Color tickColor;
  final double tickWidth;
  final double tickLength;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    final paint = Paint()
      ..color = tickColor
      ..strokeWidth = tickWidth
      ..strokeCap = StrokeCap.round;

    final inner = radius - tickLength;
    final step = 2 * math.pi / tickCount;

    for (var i = 0; i < tickCount; i++) {
      final angle = i * step;
      final c = math.cos(angle);
      final s = math.sin(angle);

      final p1 = center + Offset(c, s) * (inner - gap);
      final p2 = center + Offset(c, s) * (radius - gap);
      canvas.drawLine(p1, p2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TickRingPainter oldDelegate) {
    return oldDelegate.tickCount != tickCount ||
        oldDelegate.tickColor != tickColor ||
        oldDelegate.tickWidth != tickWidth ||
        oldDelegate.tickLength != tickLength ||
        oldDelegate.gap != gap;
  }
}

