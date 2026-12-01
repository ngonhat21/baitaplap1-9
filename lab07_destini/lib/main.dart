import 'package:flutter/material.dart';
import 'story_node.dart';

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
  String _current = 'start';

  @override
  Widget build(BuildContext context) {
    final node = story[_current]!;
    return Scaffold(
      appBar: AppBar(title: const Text('Destini')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(node.text, style: const TextStyle(fontSize: 24)),
                const SizedBox(height: 20),
                for (final choice in node.choices)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: FilledButton(
                      onPressed: () => setState(() => _current = choice.next),
                      child: Text(choice.label),
                    ),
                  ),
                if (node.choices.isEmpty)
                  FilledButton(
                    onPressed: () => setState(() => _current = 'start'),
                    child: const Text('Bắt đầu lại'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
