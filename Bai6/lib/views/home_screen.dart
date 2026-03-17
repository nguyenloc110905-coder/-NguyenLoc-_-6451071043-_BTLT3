import 'package:flutter/material.dart';
import '../models/position_model.dart';
import '../utils/constants.dart';
import '../widget/draggable_circle_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PositionModel _position = PositionModel(x: 150, y: 250);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keo Hinh Tron'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.orange.shade50,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Text(
              'MSSV: $mssv  |  Sinh vien: $studentName',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.orange,
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    // Background hint
                    const Center(
                      child: Text(
                        'Keo hinh tron den bat ky vi tri nao',
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ),
                    // Draggable circle
                    Positioned(
                      left: _position.x,
                      top: _position.y,
                      child: DraggableCircleWidget(
                        onPanUpdate: (details) {
                          setState(() {
                            _position.updatePosition(
                              details.delta.dx,
                              details.delta.dy,
                            );
                            _position.clamp(
                              constraints.maxWidth,
                              constraints.maxHeight,
                              circleSize,
                            );
                          });
                        },
                      ),
                    ),
                    // Position display
                    Positioned(
                      bottom: 16,
                      left: 0,
                      right: 0,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 32),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Vi tri: x=${_position.x.toStringAsFixed(1)}, y=${_position.y.toStringAsFixed(1)}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
