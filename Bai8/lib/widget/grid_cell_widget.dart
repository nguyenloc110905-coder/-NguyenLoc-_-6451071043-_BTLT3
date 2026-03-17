import 'package:flutter/material.dart';
import '../models/grid_item_model.dart';

class GridCellWidget extends StatelessWidget {
  final GridItemModel item;
  final VoidCallback onTap;

  const GridCellWidget({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: item.color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${item.index + 1}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (item.isTapped)
                const Icon(Icons.check_circle, color: Colors.white70, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
