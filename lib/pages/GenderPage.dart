import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GenderPage extends StatefulWidget {
  const GenderPage({super.key});

  @override
  State<GenderPage> createState() => _GenderPageState();
}

class _GenderPageState extends State<GenderPage> {
  final _controller = TextEditingController();
  String _gender = '';
  double _probability = 0.0;
  bool _loading = false;

  Future<void> _predictGender() async {
    if (_controller.text.isEmpty) return;

    setState(() {
      _loading = true;
    });

    try {
      final response = await http.get(
        Uri.parse('https://api.genderize.io/?name=${_controller.text}'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _gender = data['gender'] ?? 'unknown';
          _probability = (data['probability'] ?? 0.0).toDouble();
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
        centerTitle: true,
        title: const Text('Predicción de Género', style: TextStyle(fontSize: 30, color: Colors.white),),
        backgroundColor: Colors.blueAccent,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              style: TextStyle(color: Colors.white),
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Ingresa un nombre',
                filled: true,
                fillColor: Colors.cyan,
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color: Colors.white),
                iconColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _predictGender,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Predecir Género'),
            ),
            const SizedBox(height: 40),
            if (_loading)
              const CircularProgressIndicator()
            else if (_gender.isNotEmpty)
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: _gender == 'male' ? Colors.blue[100] : Colors.pink[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _gender == 'male' ? Icons.man : Icons.woman,
                      size: 80,
                      color: _gender == 'male' ? Colors.blue : Colors.pink,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _gender == 'male' ? 'Masculino' : 'Femenino',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: _gender == 'male' ? Colors.blue : Colors.pink,
                      ),
                    ),
                    Text(
                      'Probabilidad: ${(_probability * 100).toStringAsFixed(1)}%',
                      style: const TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}