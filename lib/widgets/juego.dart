import 'package:flutter/material.dart';

class Juego extends StatelessWidget {
  const Juego({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Judgment"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // 🔥 Imagen del juego
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/juego1.jpg",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {},
              child: const Text("JUGAR"),
            ),

            const SizedBox(height: 30),

            RichText(
  textAlign: TextAlign.center,
  text: const TextSpan(
    style: TextStyle(fontSize: 18, color: Colors.black),
    children: [
      TextSpan(text: "Estado de la descarga:\n"),
      TextSpan(
        text: "Instalado",
        style: TextStyle(color: Colors.blue),
      ),
    ],
  ),
),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Icon(Icons.gamepad),
                Icon(Icons.dashboard),
                Icon(Icons.person),
              ],
            )
          ],
        ),
      ),
    );
  }
}