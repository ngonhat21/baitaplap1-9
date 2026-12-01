import 'dart:convert';

import 'package:http/http.dart' as http;

class Weather {
  const Weather(this.city, this.temperature, this.humidity);

  final String city;
  final double temperature;
  final int humidity;
}

class WeatherService {
  Future<Map<String, dynamic>> _read(Uri url) async {
    final response = await http.get(url).timeout(const Duration(seconds: 12));
    if (response.statusCode != 200) {
      throw StateError('HTTP ${response.statusCode}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Weather?> find(String name) async {
    final query = await _read(Uri.https(
      'geocoding-api.open-meteo.com',
      '/v1/search',
      {'name': name, 'count': '1', 'language': 'vi'},
    ));
    final matches = query['results'] as List<dynamic>?;
    if (matches == null || matches.isEmpty) return null;
    final city = matches.first as Map<String, dynamic>;
    final forecast = await _read(Uri.https(
      'api.open-meteo.com',
      '/v1/forecast',
      {
        'latitude': city['latitude'].toString(),
        'longitude': city['longitude'].toString(),
        'current': 'temperature_2m,relative_humidity_2m',
      },
    ));
    final current = forecast['current'] as Map<String, dynamic>;
    return Weather(
      city['name'] as String,
      (current['temperature_2m'] as num).toDouble(),
      (current['relative_humidity_2m'] as num).toInt(),
    );
  }
}
