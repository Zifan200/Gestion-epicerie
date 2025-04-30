import 'package:flutter/material.dart';

class EpiceriePage extends StatelessWidget {
  const EpiceriePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Épicerie'),
        centerTitle: true,
        backgroundColor: Colors.green, // Couleur de l'AppBar
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.shopping_cart, // Icône de panier
              size: 80,
              color: Colors.green, // Couleur de l'icône
            ),
            const SizedBox(height: 16), // Espacement entre l'icône et le texte
            const Text(
              'Bienvenue dans notre épicerie !',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black54, // Couleur du texte
              ),
            ),
          ],
        ),
      ),
    );
  }
}
