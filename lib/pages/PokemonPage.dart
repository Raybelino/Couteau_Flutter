import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {
  final _controller = TextEditingController();
  Map<String, dynamic>? _pokemonData;
  bool _loading = false;
  final _audioPlayer = AudioPlayer();

  Future<void> _fetchPokemon() async {
    if (_controller.text.isEmpty) return;

    setState(() {
      _loading = true;
    });

    try {
      final response = await http.get(
        Uri.parse('https://pokeapi.co/api/v2/pokemon/${_controller.text.toLowerCase()}'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _pokemonData = data;
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _playSound() async {
    if (_pokemonData != null) {
      final sound = _pokemonData!['cries']?['latest'] ?? '';
      if (sound.isNotEmpty) {
        await _audioPlayer.play(UrlSource(sound));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: const Text('Búsqueda de Pokémon', style: TextStyle(color: Colors.white),),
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
                labelText: 'Nombre del Pokémon',
                hintText: 'Ej: pikachu',
                filled: true,
                fillColor: Colors.cyan,
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color: Colors.white),
                hintStyle: TextStyle(color: Colors.white),
                iconColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _fetchPokemon,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Buscar Pokémon'),
            ),
            const SizedBox(height: 20),
            if (_loading)
              const CircularProgressIndicator()
            else if (_pokemonData != null)
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Image.network(
                        _pokemonData!['sprites']['front_default'] ?? '',
                        height: 200,
                      ),
                      Text(
                        _pokemonData!['name'].toUpperCase(),
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const SizedBox(height: 10),
                      Text('Experiencia base: ${_pokemonData!['base_experience']}', style: TextStyle(color: Colors.white),),
                      const SizedBox(height: 20),
                      const Text('Habilidades:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                      ...(_pokemonData!['abilities'] as List).map((ability) {
                        return Text('• ${ability['ability']['name']}', style: TextStyle(color: Colors.white),);
                      }),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _playSound,
                        icon: const Icon(Icons.volume_up),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                        label: const Text('Reproducir Sonido'),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}