import 'package:flutter/material.dart';

class CartShow extends StatefulWidget {
  const CartShow({super.key});

  @override
  State<CartShow> createState() => _CartShowState();
}

class _CartShowState extends State<CartShow> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.shopping_cart_outlined, // Icône de panier vide
            size: 80,
            color: Colors.grey, // Couleur de l'icône
          ),
          const SizedBox(height: 16), // Espacement entre l'icône et le texte
          const Text(
            'Votre panier est vide.',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black54, // Couleur du texte
            ),
          ),
          const SizedBox(height: 24), // Espacement entre le texte et le bouton
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue, // Couleur de fond du bouton
              foregroundColor: Colors.white, // Couleur du texte
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 12.0,
              ),
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/home');
            },
            child: const Text(
              'Retour à l\'accueil',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
