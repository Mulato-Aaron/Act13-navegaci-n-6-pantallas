import 'package:flutter/material.dart';
import '../main.dart'; // Importante para usar CustomAppBar

class TiendaScreen extends StatelessWidget {
  const TiendaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: "TIENDA"),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildImageCard("https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/header.jpg"),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Juegos Destacados", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            _buildImageCard("https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/descarga.jpg"),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCard(String url) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(url, fit: BoxFit.cover, width: double.infinity),
      ),
    );
  }
}