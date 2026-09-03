import 'package:flutter/material.dart';
import 'package:flutter_bezier_curves/model/control_points.dart';
import 'package:flutter_bezier_curves/model/draw_grid.dart';

class DrawCurve extends CustomPainter {
  final double parameter;
  final List<ControlPoints> points;

  DrawCurve({required this.parameter, required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width / 2, size.height / 2);

    final pointsPaint = Paint()..style = PaintingStyle.fill;
    final pointPaint = Paint()
      ..style
      ..color = Color.fromARGB(255, 255, 255, 255);
    final polygonPaint = Paint()
      ..color = Color.fromARGB(255, 255, 255, 255)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final cellSize = DrawGrid.cellSize;

    if (points.length > 1) {
      final path = Path();

      path.moveTo(points[0].posX * cellSize, -points[0].posY * cellSize);

      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].posX * cellSize, -points[i].posY * cellSize);
      }

      canvas.drawPath(path, polygonPaint);
    }

    for (final point in points) {
      pointsPaint.color = point.color;

      canvas.drawCircle(
        Offset(point.posX * cellSize, -point.posY * cellSize),
        4,
        pointsPaint,
      );
    }

    ControlPoints found = ControlPoints.findPointWithDeCasteljau(
      points,
      parameter,
    );

    canvas.drawCircle(
      Offset(found.posX * cellSize, -found.posY * cellSize),
      2,
      pointPaint,
    );

    final textPainter = TextPainter(
      text: TextSpan(
        text:
            '(${found.posX.toStringAsFixed(2)} ${found.posY.toStringAsFixed(2)})',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontFamily: 'JetBrainsMono',
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
          shadows: [
            Shadow(color: Colors.grey, blurRadius: 2, offset: Offset(1, 1)),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    final textOffset = Offset(
      (found.posX + 2) * cellSize,
      (-found.posY - 0.4) * cellSize,
    );

    const horizontalPadding = 2.0;
    const verticalPadding = 2.0;

    final backgroundPaint = Paint()..color = const Color.fromARGB(255, 0, 0, 0);
    final backgroundRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        textOffset.dx - horizontalPadding,
        textOffset.dy - verticalPadding,
        textPainter.width + horizontalPadding * 2,
        textPainter.height + verticalPadding * 2,
      ),
      const Radius.circular(16),
    );

    canvas.drawRRect(backgroundRect, backgroundPaint);

    textPainter.paint(canvas, textOffset);
  }

  @override
  bool shouldRepaint(covariant DrawCurve oldDelegate) {
    return true;
  }
}
