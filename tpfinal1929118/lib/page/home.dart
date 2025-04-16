import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    // Récupérer l'utilisateur actuellement connecté
    final User? user = FirebaseAuth.instance.currentUser;

    // Récupérer le nom d'utilisateur
    final String? displayName = user?.displayName;

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Text(
          displayName != null
              ? 'Welcome, $displayName!' // Affiche le nom de l'utilisateur
              : 'Welcome!',
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
