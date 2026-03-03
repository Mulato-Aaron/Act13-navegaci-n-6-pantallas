import 'package:flutter/material.dart';
import '../main.dart';
import 'juego.dart';

class BibliotecaScreen extends StatelessWidget {
  const BibliotecaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> gameImages = [
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/juego1.jpg",
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego2.JPG",
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego3.jpg",
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego4.jpg",
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego5.jpg",
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego6.jfif",
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego7.jpg",
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego8.jpg",
      "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego9.jfif",
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: "BIBLIOTECA"),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.7,
          ),
          itemCount: gameImages.length,
          itemBuilder: (context, index) {
            return GameItem(
              imageUrl: gameImages[index],
              onTap: () {
                if (index == 0) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const Juego()),
                  );
                }
              },
            );
          },
        ),
      ),
    );
  }
}

class GameItem extends StatefulWidget {
  final String imageUrl;
  final VoidCallback onTap;

  const GameItem({
    super.key,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  State<GameItem> createState() => _GameItemState();
}

class _GameItemState extends State<GameItem> {
  double scale = 1.0;

  void _hover(bool isHovering) {
    setState(() {
      scale = isHovering ? 1.1 : 1.0;
    });
  }

  void _tapDown(TapDownDetails details) {
    setState(() {
      scale = 1.1;
    });
  }

  void _tapUp(TapUpDetails details) {
    setState(() {
      scale = 1.0;
    });
  }

  void _tapCancel() {
    setState(() {
      scale = 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _hover(true),
      onExit: (_) => _hover(false),
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: _tapDown,
        onTapUp: _tapUp,
        onTapCancel: _tapCancel,
        child: AnimatedScale(
          scale: scale,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeInOut,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              widget.imageUrl,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}