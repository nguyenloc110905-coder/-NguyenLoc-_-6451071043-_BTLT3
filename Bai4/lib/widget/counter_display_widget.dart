import 'package:flutter/material.dart';

class CounterDisplayWidget extends StatelessWidget {
  final int count;

  const CounterDisplayWidget({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Tap count: $count',
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          count == 0 ? 'Chua co tap nao!' : 'Da tap $count lan',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
