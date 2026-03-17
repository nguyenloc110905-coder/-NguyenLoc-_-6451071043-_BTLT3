import 'package:flutter/material.dart';

class PositionModel {
  double x;
  double y;

  PositionModel({this.x = 150.0, this.y = 300.0});

  void updatePosition(double dx, double dy) {
    x += dx;
    y += dy;
  }

  Offset get offset => Offset(x, y);

  void clamp(double maxX, double maxY, double size) {
    if (x < 0) x = 0;
    if (y < 0) y = 0;
    if (x > maxX - size) x = maxX - size;
    if (y > maxY - size) y = maxY - size;
  }
}
