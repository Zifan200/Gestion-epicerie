import 'package:flutter/material.dart';
import 'package:tpfinal1929118/widgets/epicerie_complete.dart';

class EpicerieCompletePage extends StatelessWidget {
  const EpicerieCompletePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste d\'épicerie complétées'),
        backgroundColor: Colors.blue, // Couleur de la barre d'application
      ),
      body: EpicerieComplete(),
    );
  }
}
