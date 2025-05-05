import 'package:flutter/material.dart';
import 'package:tpfinal1929118/widgets/historique_list.dart';

class HistoriquePage extends StatelessWidget {
  const HistoriquePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique des listes de courses'),
        backgroundColor: Colors.blue, // Couleur de la barre d'application
      ),
      body: HistoriqueList(),
    );
  }
}
