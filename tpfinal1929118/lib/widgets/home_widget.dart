import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';
import 'package:tpfinal1929118/widgets/articles_fetch.dart'; // Import du nouveau fichier

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;
    final String? displayName = user?.displayName;
    final bool isLoggedIn = Provider.of<MonProvider>(context).loggedIn;

    return Column(
      children: [
        // Section supérieure : Bienvenue et boutons
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isLoggedIn
                    ? 'Welcome, ${displayName ?? "User"}!'
                    : 'Welcome! Please log in.',
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    child: const Text("Créer un article"),
                    onPressed: () {
                      if (isLoggedIn) {
                        Navigator.pushNamed(context, '/article_page');
                      } else {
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
                  ElevatedButton(
                    child: const Text("Créer une catégorie"),
                    onPressed: () {
                      if (isLoggedIn) {
                        Navigator.pushNamed(context, '/categorie_page');
                      } else {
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
            ],
          ),
        ),
        const Divider(), // Séparation entre les sections
        // Section inférieure : Liste des articles
        const ArticleFetch(), // Appel du widget ArticleFetch
      ],
    );
  }
}
