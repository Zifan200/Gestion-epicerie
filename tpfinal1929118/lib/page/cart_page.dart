import 'package:flutter/material.dart';
import 'package:tpfinal1929118/widgets/cart_show.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panier'),
        backgroundColor: Colors.blue, // Couleur de la barre d'application
        actions: [
          ElevatedButton(
            key: const Key('epicerie_complete_button'),
            child: const Text(
              'Historique des listes d\'épicerie',
            ), // Texte du bouton
            onPressed: () {
              Navigator.pushNamed(context, '/historique_page');
            },
          ),
        ],
      ),
      body: CartShow(),
    );
  }
}
