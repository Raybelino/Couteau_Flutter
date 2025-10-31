import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class UniversityPage extends StatefulWidget {
  const UniversityPage({super.key});

  @override
  State<UniversityPage> createState() => _UniversityPageState();
}

class _UniversityPageState extends State<UniversityPage> {
  final _controller = TextEditingController();
  List<dynamic> _universities = [];
  bool _loading = false;

  Future<void> _fetchUniversities() async {
    if (_controller.text.isEmpty) return;

    setState(() {
      _loading = true;
    });

    try {
      final response = await http.get(
        Uri.parse('https://adamix.net/proxy.php?country=${_controller.text}'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _universities = data is List ? data : [];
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
        title: const Text('Universidades', style: TextStyle(color: Colors.white),),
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
                labelText: 'Nombre del país (en inglés)',
                hintText: 'Ej: Dominican Republic',
                hintStyle: TextStyle(color: Colors.white),
                filled: true,
                fillColor: Colors.cyan,
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color: Colors.white),
                iconColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _fetchUniversities,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Buscar Universidades'),
            ),
            const SizedBox(height: 20),
            if (_loading)
              const CircularProgressIndicator()
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _universities.length,
                  itemBuilder: (context, index) {
                    final uni = _universities[index];
                    return Card(
                      color: Colors.cyan,
                      child: ListTile(
                        leading: const Icon(Icons.school, color: Colors.blue),
                        title: Text(uni['name'] ?? '', style: TextStyle(color: Colors.white),),
                        subtitle: Text(uni['domains']?.join(', ') ?? '', style: TextStyle(color: Colors.white),),
                        trailing: IconButton(
                          icon: const Icon(Icons.open_in_new, color: Colors.white,),
                          onPressed: () async {
                            final url = uni['web_pages']?[0] ?? '';
                            if (url.isNotEmpty) {
                              final uri = Uri.parse(url);
                              await launchUrl(
                                uri,
                                mode: LaunchMode.externalApplication,
                              );
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}