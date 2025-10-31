import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: const Text('Acerca de', style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blueAccent,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage("assets/foto_perfil.png"),
              ),
              const SizedBox(height: 20),
              const Text(
                'JORGE ACOSTA',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 10),
              const Text(
                'Desarrollador Flutter',
                style: TextStyle(fontSize: 18, color: Colors.cyan),
              ),
              const SizedBox(height: 30),
              const ListTile(
                leading: Icon(Icons.email, color: Colors.white),
                title: Text('jrayberacarvajal@gmail.com', style: TextStyle(color: Colors.white)),
              ),
              const ListTile(
                leading: Icon(Icons.phone, color: Colors.white),
                title: Text('+1 (849)-463-2513', style: TextStyle(color: Colors.white)),
              ),
              const ListTile(
                leading: Icon(Icons.location_on, color: Colors.white,),
                title: Text('Santo Domingo, República Dominicana', style: TextStyle(color: Colors.white)),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () async {
                  final url = 'https://www.linkedin.com/in/jorge-rayber-acosta-carvajal-4136b734a/';
                  if (url.isNotEmpty) {
                    final uri = Uri.parse(url);
                    await launchUrl(
                      uri,
                      mode: LaunchMode.externalApplication,
                    );
                  }
                },
                icon: const Icon(Icons.work),
                label: const Text('Disponible para trabajos'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}