import 'package:couteau_flutter/pages/AboutPage.dart';
import 'package:couteau_flutter/pages/AgePage.dart';
import 'package:couteau_flutter/pages/GenderPage.dart';
import 'package:couteau_flutter/pages/NewsPage.dart';
import 'package:couteau_flutter/pages/PokemonPage.dart';
import 'package:couteau_flutter/pages/UniversityPage.dart';
import 'package:couteau_flutter/pages/WeatherPage.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Couteau - Caja de Herramientas', style: TextStyle(fontSize: 30, color: Colors.white),),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Icon(Icons.handyman, size: 100, color: Colors.blueAccent),
            const SizedBox(height: 20),
            const Text(
              'Aplicación Multiherramienta',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                padding: const EdgeInsets.all(20),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  _buildMenuCard(context, 'Género', Icons.person, const GenderPage()),
                  _buildMenuCard(context, 'Edad', Icons.cake, const AgePage()),
                  _buildMenuCard(context, 'Universidades', Icons.school, const UniversityPage()),
                  _buildMenuCard(context, 'Clima RD', Icons.wb_sunny, const WeatherPage()),
                  _buildMenuCard(context, 'Pokémon', Icons.catching_pokemon, const PokemonPage()),
                  _buildMenuCard(context, 'Noticias', Icons.article, const NewsPage()),
                  _buildMenuCard(context, 'Acerca de', Icons.info, const AboutPage()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, Widget page) {
    return Card(
      color: Colors.black12,
      elevation: 4,
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => page));
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.blueAccent),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 16, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}