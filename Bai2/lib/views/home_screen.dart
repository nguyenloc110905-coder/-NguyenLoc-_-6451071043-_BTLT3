import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widget/color_square_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Double Tap Demo'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.blue.shade50,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Text(
              'MSSV: $mssv  |  Sinh vien: $studentName',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.blue,
              ),
            ),
          ),
          const Expanded(
            child: Center(
              child: ColorSquareWidget(),
            ),
          ),
        ],
      ),
    );
  }
}
