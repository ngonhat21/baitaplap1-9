import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'note.dart';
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
  static const _labels = ['Do', 'Re', 'Mi', 'Fa', 'Sol', 'La', 'Si'];
  static const _frequencies = [261.63, 293.66, 329.63, 349.23, 392.00, 440.00, 493.88];
  static const _colors = [Colors.red, Colors.orange, Colors.yellow, Colors.green,
    Colors.cyan, Colors.blue, Colors.purple];
  final _player = AudioPlayer();
  late final _notes = _frequencies.map(buildNote).toList();
  bool _starting = false;

  Future<void> _play(int index) async {
    if (_starting) return;
    _starting = true;
    try {
      await _player.stop();
      if (!mounted) return;
      await _player.play(BytesSource(_notes[index], mimeType: 'audio/wav'));
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không phát được âm thanh.')),
        );
      }
    } finally {
      _starting = false;
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Xylophone')),
    body: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List.generate(_labels.length, (i) => Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: _colors[i],
              foregroundColor: Colors.black,
              shape: const RoundedRectangleBorder(),
            ),
            onPressed: () => _play(i),
            child: Text(_labels[i], style: const TextStyle(fontSize: 20)),
          ),
        )),
      ),
    ),
  );
}
