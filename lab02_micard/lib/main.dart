import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: LabPage(),
));

class LabPage extends StatelessWidget {
  const LabPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Color(0xFF00695C),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(radius: 52, child: Text('NT', style: TextStyle(fontSize: 32))),
                SizedBox(height: 16),
                Text('Ngô Thế Nhật', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                Text('Sinh viên Công nghệ thông tin', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 17)),
                SizedBox(height: 20),
                Card(child: ListTile(leading: Icon(Icons.school), title: Text('Lớp 23IT.B149'))),
                Card(child: ListTile(leading: Icon(Icons.email), title: Text('nhatnt.23itb@vku.udn.vn'))),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
