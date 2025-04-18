import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';
import 'package:provider/provider.dart';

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

    // Vérifie l'état de connexion via le Provider
    final bool isLoggedIn = Provider.of<MonProvider>(context).loggedIn;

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
                Provider.of<MonProvider>(
                  context,
                  listen: false,
                ).setLogout(); // Met à jour l'état via le Provider
                setState(() {}); // Met à jour l'interface utilisateur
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isLoggedIn
                  ? 'Welcome, ${displayName ?? "User"}!' // Affiche le nom de l'utilisateur s'il est connecté
                  : 'Welcome! Please log in.', // Message pour les utilisateurs non connectés
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              child: const Text("Créer un article"),
              onPressed: () {
                if (isLoggedIn) {
                  // Si l'utilisateur est connecté, redirige vers la page de création d'article
                  Navigator.pushNamed(context, '/article_page');
                } else {
                  // Si l'utilisateur n'est pas connecté, affiche un message et redirige vers la page de connexion
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Vous devez être connecté pour créer un article.',
                      ),
                      duration: Duration(seconds: 3),
                    ),
                  );
                  Navigator.pushNamed(context, '/login');
                }
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              child: const Text("Créer une catégorie"),
              onPressed: () {
                if (isLoggedIn) {
                  // Si l'utilisateur est connecté, redirige vers la page de création de catégorie
                  Navigator.pushNamed(context, '/categorie_page');
                } else {
                  // Si l'utilisateur n'est pas connecté, affiche un message et redirige vers la page de connexion
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Vous devez être connecté pour créer une catégorie.',
                      ),
                      duration: Duration(seconds: 3),
                    ),
                  );
                  Navigator.pushNamed(context, '/login');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
