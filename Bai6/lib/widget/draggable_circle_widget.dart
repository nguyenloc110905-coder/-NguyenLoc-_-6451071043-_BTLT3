import 'package:flutter/material.dart';

class DraggableCircleWidget extends StatelessWidget {
  final Function(DragUpdateDetails) onPanUpdate;

  const DraggableCircleWidget({super.key, required this.onPanUpdate});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: onPanUpdate,
      child: Container(
        width: 80,
        height: 80,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            colors: [Colors.orangeAccent, Colors.deepOrange],
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black38,
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: const Center(
          child: Icon(Icons.open_with, color: Colors.white, size: 32),
        ),
      ),
    );
  }
}
