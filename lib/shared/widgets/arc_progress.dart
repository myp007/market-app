import 'dart:math';
import 'package:flutter/material.dart';
import 'package:nexus_market_app/core/constants/app_colors.dart';

class ArcProgress extends StatelessWidget {
  final double percentage; // 0-100
  final double size;
  final double strokeWidth;

  const ArcProgress({
    super.key,
    required this.percentage,
    this.size = 40,
    this.strokeWidth = 4,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size / 2 + strokeWidth, // Half circle + stroke
      child: CustomPaint(
        painter: _ArcPainter(
          percentage: percentage,
          strokeWidth: strokeWidth,
          color: AppColors.primary,
          backgroundColor: AppColors.primary100,
        ),
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  final double percentage;
  final double strokeWidth;
  final Color color;
  final Color backgroundColor;

  _ArcPainter({
    required this.percentage,
    required this.strokeWidth,
    required this.color,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Only draw upper half
    final rect = Rect.fromLTWH(0, 0, size.width, size.height * 2);
    final startAngle = pi;
    final sweepAngle = pi;

    final paintBg = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;

    canvas.drawArc(rect, startAngle, sweepAngle, false, paintBg);

    final paintFg = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;

    // Handle percentage
    final sweep = (percentage / 100) * pi;
    // We want to fill from left to right? or symmetrical?
    // H5 seems to be a gauge. Assuming 0-100 maps to 0-180 degrees.
    
    canvas.drawArc(rect, startAngle, sweep, false, paintFg);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
