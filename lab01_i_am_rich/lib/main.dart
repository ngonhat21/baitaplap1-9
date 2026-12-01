import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: LabPage(),
));

class LabPage extends StatelessWidget {
  const LabPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFF14213D),
    appBar: AppBar(title: const Text('I Am Rich'), centerTitle: true),
    body: const Center(
      child: Icon(Icons.diamond, size: 150, color: Colors.lightBlueAccent),
    ),
  );
}
