import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Recuadros con información'),
          backgroundColor: Colors.blueAccent,
        ),
        body: const InfoCardsList(),
      ),
    );
  }
}

class InfoCardsList extends StatelessWidget {
  const InfoCardsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: const [
        InfoCard(
          icon: Icons.person,
          title: 'Usuario',
          description: 'Información del perfil del usuario actual.',
          color: Colors.blueAccent,
        ),
        InfoCard(
          icon: Icons.settings,
          title: 'Configuración',
          description: 'Ajustes y preferencias de la aplicación.',
          color: Colors.green,
        ),
        InfoCard(
          icon: Icons.notifications,
          title: 'Notificaciones',
          description: 'Mensajes y alertas importantes.',
          color: Colors.orange,
        ),
      ],
    );
  }
}

class InfoCard extends StatelessWidget {
  final IconData? icon;
  final String title;
  final String description;
  final Color color;

  const InfoCard({
    super.key,
    this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color,
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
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
