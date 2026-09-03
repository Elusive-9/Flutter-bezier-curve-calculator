import 'package:flutter/material.dart';

class DrawGrid extends CustomPainter {
  static const double cellSize = 10;
  static const double coordinateRange = 201;
  static const double canvasSize = coordinateRange * 2 * cellSize;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0xC7424242)
      ..strokeWidth = 1;

    final axisPaint = Paint()
      ..color = const Color(0xC7636363)
      ..strokeWidth = 2;

    canvas.translate(size.width / 2, size.height / 2);

    for (double x = 0; x <= size.width / 2; x += cellSize) {
      canvas.drawLine(
        Offset(x, -size.height / 2),
        Offset(x, size.height / 2),
        x == 0 ? axisPaint : gridPaint,
      );

      if (x != 0) {
        canvas.drawLine(
          Offset(-x, -size.height / 2),
          Offset(-x, size.height / 2),
          gridPaint,
        );
      }
    }

    for (double y = 0; y <= size.height / 2; y += cellSize) {
      canvas.drawLine(
        Offset(-size.width / 2, y),
        Offset(size.width / 2, y),
        y == 0 ? axisPaint : gridPaint,
      );

      if (y != 0) {
        canvas.drawLine(
          Offset(-size.width / 2, -y),
          Offset(size.width / 2, -y),
          gridPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant DrawGrid oldDelegate) {
    return false;
  }
}