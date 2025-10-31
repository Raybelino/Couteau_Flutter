import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  Map<String, dynamic>? _weatherData;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    try {
      final response = await http.get(
        Uri.parse('https://wttr.in/Santo+Domingo?format=j1'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final current = data['current_condition'][0];
        setState(() {
          _weatherData = {
            'temp': int.parse(current['temp_C']),
            'description': current['weatherDesc'][0]['value'],
            'humidity': int.parse(current['humidity']),
            'wind_speed': int.parse(current['windspeedKmph']),
            'feels_like': int.parse(current['FeelsLikeC']),
          };
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: const Text('Clima en República Dominicana', style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blueAccent,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wb_sunny, size: 100, color: Colors.orange),
            const SizedBox(height: 20),
            Text(
              '${_weatherData!['temp']}°C',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            Text(
              _weatherData!['description'],
              style: const TextStyle(fontSize: 24, color: Colors.white),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Icon(Icons.water_drop, size: 40, color: Colors.white,),
                    Text('${_weatherData!['humidity']}%', style: TextStyle(color: Colors.white),),
                    const Text('Humedad', style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    const Icon(Icons.air, size: 40, color: Colors.white,),
                    Text('${_weatherData!['wind_speed']} km/h', style: TextStyle(color: Colors.white),),
                    const Text('Viento', style: TextStyle(color: Colors.white),),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
