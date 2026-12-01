import 'package:flutter/material.dart';
import 'bmi_calculator.dart';
import 'result_page.dart';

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
  int _height = 170;
  int _weight = 65;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('BMI Calculator')),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            children: [
              Text('Chiều cao: $_height cm', style: const TextStyle(fontSize: 22)),
              Slider(
                value: _height.toDouble(), min: 80, max: 230, divisions: 150,
                onChanged: (value) => setState(() => _height = value.round()),
              ),
              Text('Cân nặng: $_weight kg', style: const TextStyle(fontSize: 22)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    tooltip: 'Giảm cân nặng',
                    onPressed: _weight > 10 ? () => setState(() => _weight--) : null,
                    icon: const Icon(Icons.remove),
                  ),
                  IconButton(
                    tooltip: 'Tăng cân nặng',
                    onPressed: _weight < 300 ? () => setState(() => _weight++) : null,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  final bmi = calculateBmi(_height, _weight);
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => ResultPage(bmi: bmi),
                  ));
                },
                child: const Text('Tính BMI'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
