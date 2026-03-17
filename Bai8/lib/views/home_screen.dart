import 'package:flutter/material.dart';
import '../models/grid_item_model.dart';
import '../utils/constants.dart';
import '../widget/grid_cell_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Color> _colorPalette = const [
    Colors.blueAccent,
    Colors.redAccent,
    Colors.greenAccent,
    Colors.orangeAccent,
    Colors.purpleAccent,
    Colors.cyanAccent,
    Colors.pinkAccent,
    Colors.tealAccent,
    Colors.amberAccent,
  ];

  late List<GridItemModel> _items;
  late List<int> _colorIndices;

  @override
  void initState() {
    super.initState();
    _items = List.generate(
      9,
      (index) => GridItemModel(index: index, color: Colors.blueAccent),
    );
    _colorIndices = List.filled(9, 0);
  }

  void _onCellTap(int index) {
    setState(() {
      _colorIndices[index] = (_colorIndices[index] + 1) % _colorPalette.length;
      _items[index].color = _colorPalette[_colorIndices[index]];
      _items[index].isTapped = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grid Gesture Demo'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.purple.shade50,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Text(
              'MSSV: $mssv  |  Sinh vien: $studentName',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.purple,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Tap vao o de doi mau',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 4,
                ),
                itemCount: 9,
                itemBuilder: (context, index) {
                  return GridCellWidget(
                    item: _items[index],
                    onTap: () => _onCellTap(index),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
