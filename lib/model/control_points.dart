import 'package:flutter/material.dart';

class ControlPoints {
  double posX;
  double posY;
  Color color;

  ControlPoints({
    required this.posX,
    required this.posY,
    this.color = const Color(0xFFFFFFFF),
  });

  static List<ControlPoints> controlPointsArray = [
    ControlPoints(posX: 0.0, posY: 0.0, color: Color(0xFFF44336)),
    ControlPoints(posX: 1.0, posY: 2.0, color: Color(0xFF4CAF50)),
    ControlPoints(posX: 3.0, posY: 2.0, color: Color(0xFF00BCD4)),
    ControlPoints(posX: 4.0, posY: 0.0, color: Color(0xFFFF9800)),
  ];

  static void addPoint(double x, double y, Color c) {
    controlPointsArray.add(ControlPoints(posX: x, posY: y, color: c));
  }

  static void removePoint(ControlPoints point) {
    controlPointsArray.remove(point);
  }
  
  static ControlPoints findPointWithDeCasteljau(List<ControlPoints> points, double parameter) {
    if (points.isEmpty) {
      ControlPoints(posX: 0, posY: 0, color: Color(0xFF000000));
    }
    var results = points;
    final diffParam = 1.0 - parameter;

    while (results.length > 1) {
      final next = <ControlPoints>[];

      for (int i = 1; i < results.length; i++) {
        next.add(
          ControlPoints(
            posX: results[i - 1].posX * diffParam + results[i].posX * parameter,
            posY: results[i - 1].posY * diffParam + results[i].posY * parameter,
            color: const Color(0xFF000000),
          ),
        );
      }

      results = next;
    }

    return results.first;
  }
}
