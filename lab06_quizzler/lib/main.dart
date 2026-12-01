import 'package:flutter/material.dart';
import 'quiz_brain.dart';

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
  final _quiz = QuizBrain();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Quizzler')),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_quiz.finished) ...[
              Text('Điểm: ${_quiz.score} / ${_quiz.total}', style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 16),
              FilledButton(onPressed: () => setState(_quiz.restart), child: const Text('Chơi lại')),
            ] else ...[
              Text('Câu ${_quiz.number} / ${_quiz.total}'),
              const SizedBox(height: 12),
              Text(_quiz.current.text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 24)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                children: [
                  FilledButton(onPressed: () => setState(() => _quiz.answer(true)), child: const Text('Đúng')),
                  OutlinedButton(onPressed: () => setState(() => _quiz.answer(false)), child: const Text('Sai')),
                ],
              ),
            ],
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                for (final correct in _quiz.results)
                  Icon(correct ? Icons.check_circle : Icons.cancel,
                      color: correct ? Colors.green : Colors.red,
                      semanticLabel: correct ? 'Đúng' : 'Sai'),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
