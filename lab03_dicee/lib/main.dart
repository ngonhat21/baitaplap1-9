import 'package:flutter/material.dart';
import 'dart:math';
void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: LabPage(),
));

class LabPage extends StatefulWidget {
  const LabPage({super.key});

  @override
  State<LabPage> createState() => _LabPageState();
}

class _LabPageState extends State<LabPage> {
  final _random = Random();
  int _left = 1;
  int _right = 1;

  int _roll() => _random.nextInt(6) + 1;

  Widget _die(int value, String side, VoidCallback onPressed) {
    const dots = [
      [4], [0, 8], [0, 4, 8], [0, 2, 6, 8],
      [0, 2, 4, 6, 8], [0, 2, 3, 5, 6, 8],
    ];
    return TextButton(
      onPressed: onPressed,
      child: Semantics(
        label: 'Xúc xắc $side, mặt $value',
        child: Container(
          width: 86,
          height: 86,
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
          child: Column(
            children: List.generate(3, (row) => Expanded(
              child: Row(
                children: List.generate(3, (column) => Expanded(
                  child: dots[value - 1].contains(row * 3 + column)
                      ? const Center(child: Icon(Icons.circle, size: 13, color: Colors.black))
                      : const SizedBox.shrink(),
                )),
              ),
            )),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.red.shade800,
    appBar: AppBar(title: const Text('Dicee'), centerTitle: true),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Wrap(
            spacing: 8,
            alignment: WrapAlignment.center,
            children: [
              _die(_left, 'trái', () => setState(() => _left = _roll())),
              _die(_right, 'phải', () => setState(() => _right = _roll())),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => setState(() {
              _left = _roll();
              _right = _roll();
            }),
            child: const Text('Tung xúc xắc'),
          ),
        ],
      ),
    ),
  );
}
