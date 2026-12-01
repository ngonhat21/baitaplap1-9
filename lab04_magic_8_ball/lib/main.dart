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
  static const _answers = ['Có', 'Không', 'Có thể', 'Hỏi lại sau', 'Chưa rõ'];
  final _random = Random();
  String _answer = '8';

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Magic 8 Ball')),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Nghĩ về một câu hỏi rồi chạm vào quả cầu.', textAlign: TextAlign.center),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              shape: const CircleBorder(),
              minimumSize: const Size.square(180),
              backgroundColor: const Color(0xFF171723),
            ),
            onPressed: () => setState(() => _answer = _answers[_random.nextInt(_answers.length)]),
            child: Text(_answer, style: const TextStyle(fontSize: 22)),
          ),
        ],
      ),
    ),
  );
}
