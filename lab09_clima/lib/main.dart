import 'package:flutter/material.dart';
import 'weather_service.dart';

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
  final _city = TextEditingController();
  final _service = WeatherService();
  bool _loading = false;
  Weather? _weather;
  String? _status;

  Future<void> _search() async {
    if (_loading) return;
    final name = _city.text.trim();
    if (name.isEmpty) {
      setState(() {
        _weather = null;
        _status = 'Hãy nhập tên thành phố.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _weather = null;
      _status = null;
    });
    try {
      final weather = await _service.find(name);
      if (!mounted) return;
      setState(() {
        _weather = weather;
        _status = weather == null ? 'Không tìm thấy thành phố.' : null;
      });
    } catch (_) {
      if (mounted) {
        setState(() => _status = 'Không tải được thời tiết. Vui lòng thử lại.');
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _city.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final weather = _weather;
    final status = _status;
    return Scaffold(
      appBar: AppBar(title: const Text('Clima')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              children: [
                TextField(
                  controller: _city,
                  onSubmitted: (_) => _search(),
                  decoration: const InputDecoration(
                    labelText: 'Thành phố',
                    hintText: 'Da Nang',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _loading ? null : _search,
                  child: const Text('Tìm thời tiết'),
                ),
                const SizedBox(height: 18),
                if (_loading) const CircularProgressIndicator(semanticsLabel: 'Đang tải'),
                if (status != null) Text(status),
                if (weather != null) ...[
                  Text(weather.city, style: const TextStyle(fontSize: 26)),
                  Text('${weather.temperature.toStringAsFixed(1)} °C', style: const TextStyle(fontSize: 40)),
                  Text('Độ ẩm: ${weather.humidity}%'),
                ],
                const SizedBox(height: 16),
                const Text('Dữ liệu thời tiết từ Open-Meteo'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
