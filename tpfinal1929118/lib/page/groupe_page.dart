import 'package:flutter/material.dart';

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
      body: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(16.0),
        color: Colors.teal[50], // Couleur d'arrière-plan douce
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white, // Couleur de fond
            borderRadius: BorderRadius.circular(16), // Coins arrondis
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1), // Ombre légère
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Center(
            child: Text(
              'Bienvenue dans la gestion des groupes !',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
