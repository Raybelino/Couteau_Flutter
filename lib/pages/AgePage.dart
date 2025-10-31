import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AgePage extends StatefulWidget {
  const AgePage({super.key});

  @override
  State<AgePage> createState() => _AgePageState();
}

class _AgePageState extends State<AgePage> {
  final _controller = TextEditingController();
  int _age = 0;
  bool _loading = false;

  Future<void> _predictAge() async {
    if (_controller.text.isEmpty) return;

    setState(() {
      _loading = true;
    });

    try {
      final response = await http.get(
        Uri.parse('https://api.agify.io/?name=${_controller.text}'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _age = data['age'] ?? 0;
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _loading = false;
      });
    }
  }

  String _getAgeCategory() {
    if (_age < 18) return 'Joven';
    if (_age < 60) return 'Adulto';
    return 'Anciano';
  }

  String _getImageUrl() {
    if (_age < 18) return 'assets/joven.png';
    if (_age < 60) return 'assets/adulto.png';
    return 'assets/viejo.png';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: const Text('Predicción de Edad', style: TextStyle(color: Colors.white),),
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
              onPressed: _predictAge,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Predecir Edad'),
            ),
            const SizedBox(height: 40),
            if (_loading)
              const CircularProgressIndicator()
            else if (_age > 0)
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'Edad estimada: $_age años',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      _getAgeCategory(),
                      style: const TextStyle(fontSize: 20, color: Colors.cyan),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: Image.asset(
                        _getImageUrl(),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.person, size: 200);
                        },
                      ),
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