import 'package:flutter/material.dart';
import 'package:tpfinal1929118/widgets/epicerie_complete_groupe.dart';

class EpicerieCompleteGroupePage extends StatelessWidget {
  const EpicerieCompleteGroupePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Récupère le groupId passé en argument lors de la navigation
    final groupId = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste d\'épicerie complétées'),
        backgroundColor: Colors.blue, // Couleur de la barre d'application
      ),
      body: EpicerieCompleteGroupe(groupId: groupId),
    );
  }
}
