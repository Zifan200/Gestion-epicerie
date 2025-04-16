import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final User? user =
        FirebaseAuth
            .instance
            .currentUser; // Vérifie si un utilisateur est connecté
    final String? displayName = user?.displayName;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          DropdownButton<String>(
            icon: const Icon(Icons.more_vert),
            items: [
              DropdownMenuItem(
                value:
                    user == null
                        ? "login"
                        : "logout", // Affiche "Login" ou "Logout"
                child: Row(
                  children: [
                    Icon(
                      user == null
                          ? Icons.login
                          : Icons.exit_to_app, // Icône appropriée
                      color: Colors.black,
                    ),
                    const SizedBox(width: 8),
                    Text(user == null ? "Login" : "Logout"), // Texte approprié
                  ],
                ),
              ),
            ],
            onChanged: (item) async {
              if (item == "logout") {
                await FirebaseAuth.instance
                    .signOut(); // Déconnecte l'utilisateur
                setState(
                  () {},
                ); // Met à jour l'interface utilisateur pour refléter la déconnexion
              } else if (item == "login") {
                Navigator.pushReplacementNamed(
                  context,
                  '/login', // Redirige vers la page Login
                );
              }
            },
          ),
        ],
      ),
      body: Center(
        child: Text(
          user != null
              ? 'Welcome, ${displayName ?? "User"}!' // Affiche le nom de l'utilisateur s'il est connecté
              : 'Welcome! Please log in.', // Message pour les utilisateurs non connectés
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
