import 'package:flutter/material.dart';
import 'package:tpfinal1929118/paysage/groupe_paysage.dart';
import 'package:tpfinal1929118/widgets/groupe_list.dart';

class GroupePage extends StatelessWidget {
  const GroupePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gérer les groupes'),
        centerTitle: true,
        backgroundColor: Colors.teal, // Couleur de l'AppBar
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), // Icône pour retourner en arrière
          onPressed: () {
            Navigator.of(context).pop(); // Retourne à la page précédente
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.group_add), // Icône pour créer un groupe
            tooltip: 'Créer un groupe',
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/groupe_create',
              ); // Navigue vers la page de création de groupe
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.person_add,
            ), // Icône pour ajouter un utilisateur
            tooltip: 'Ajouter un utilisateur',
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/groupe_add_user',
              ); // Navigue vers la page d'ajout d'utilisateur
            },
          ),
        ],
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          if (orientation == Orientation.landscape) {
            return const GroupePaysage(); // Mode paysage
          } else {
            return const GroupeList(); // Mode portrait
          }
        },
      ),
    );
  }
}
