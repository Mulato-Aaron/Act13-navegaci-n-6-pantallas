import 'package:flutter/material.dart';
import '../main.dart';
import 'editarperfil.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> friendPhotos = [
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Foto1.JPG",
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/foto2real.JPG",
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Foto3.JPG",
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: "PERFIL"),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListTile(
              leading: const CircleAvatar(
                radius: 30,
                child: Icon(Icons.person, size: 40),
              ),
              title: const Text(
                "Usuario",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              subtitle: Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  height: 30,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => EditarPerfil()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: Colors.black, width: 1),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    child: const Text(
                      "Editar ✎",
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ["Juegos", "Logros", "Amigos"]
                  .map((label) =>
                      OutlinedButton(onPressed: () {}, child: Text(label)))
                  .toList(),
            ),
            const SizedBox(height: 20),
            const Text(
              "Amigos",
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: friendPhotos
                  .map((url) => _AvatarFriend(imageUrl: url))
                  .toList(),
            ),
            const Divider(height: 40),
            const Text(
              "Logros",
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _TrophyIcon(color: Colors.amber, label: "1"),
                _TrophyIcon(color: Colors.grey, label: "2"),
                _TrophyIcon(color: Colors.brown, label: "3"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AvatarFriend extends StatelessWidget {
  final String imageUrl;
  const _AvatarFriend({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.blue, width: 2),
        ),
        child: CircleAvatar(
          radius: 35,
          backgroundColor: Colors.grey,
          backgroundImage: NetworkImage(imageUrl),
        ),
      ),
    );
  }
}

class _TrophyIcon extends StatelessWidget {
  final Color color;
  final String label;
  const _TrophyIcon({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          Icon(Icons.emoji_events, size: 50, color: color),
          Text(label,
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}