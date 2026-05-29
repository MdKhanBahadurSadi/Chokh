import 'package:flutter/material.dart';
import 'package:chokh/models/detection_result.dart';

class BBoxPainter extends CustomPainter {
  final List<DetectionResult> detections;
  final Size previewSize;

  const BBoxPainter({
    required this.detections,
    required this.previewSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final List<Color> colors = [
      const Color(0xFF00C896),
      const Color(0xFFFF6B6B),
      const Color(0xFF4ECDC4),
      const Color(0xFFFFE66D),
      const Color(0xFFA29BFE),
    ];

    for (int i = 0; i < detections.length; i++) {
      final det = detections[i];
      final color = colors[i % colors.length];

      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5;

      final left = det.left * size.width;
      final top = det.top * size.height;
      final right = det.right * size.width;
      final bottom = det.bottom * size.height;

      final rect = Rect.fromLTRB(left, top, right, bottom);
      canvas.drawRect(rect, paint);

      // Draw label background
      final bgPaint = Paint()..color = color;
      canvas.drawRect(
        Rect.fromLTWH(left, top - 20, (right - left).clamp(0, size.width), 20),
        bgPaint,
      );

      // Draw text
      final textPainter = TextPainter(
        text: TextSpan(
          text: "${det.label} ${(det.confidence * 100).toStringAsFixed(0)}%",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(left + 4, top - 18));
    }
  }

  @override
  bool shouldRepaint(covariant BBoxPainter oldDelegate) {
    return oldDelegate.detections != detections;
  }
}
