import 'package:flutter/material.dart';

class HistoriquePage extends StatelessWidget {
  const HistoriquePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique des commandes'),
        backgroundColor: Colors.blue, // Couleur de la barre d'application
      ),
      body: Center(child: const Text('Aucune commande passée.')),
    );
  }
}
