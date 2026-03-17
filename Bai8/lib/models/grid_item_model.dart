import 'package:flutter/material.dart';

class GridItemModel {
  final int index;
  Color color;
  bool isTapped;

  GridItemModel({
    required this.index,
    this.color = Colors.blueAccent,
    this.isTapped = false,
  });
}
