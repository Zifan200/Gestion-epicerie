import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';
import 'package:tpfinal1929118/widgets/articles_fetch.dart';

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = Provider.of<MonProvider>(context).loggedIn;

    return Column(
      children: [
        // Section supérieure : Boutons conditionnels
        Padding(
          padding: const EdgeInsets.all(16.0),
          child:
              isLoggedIn
                  ? Column(
                    children: [
                      // Première ligne : Créer un article et Créer une catégorie
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue, // Couleur de fond
                              foregroundColor: Colors.white, // Couleur du texte
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                                vertical: 12.0,
                              ),
                            ),
                            child: const Text('Créer un article'),
                            onPressed: () {
                              Navigator.pushNamed(context, '/article_page');
                            },
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green, // Couleur de fond
                              foregroundColor: Colors.white, // Couleur du texte
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                                vertical: 12.0,
                              ),
                            ),
                            child: const Text('Créer une catégorie'),
                            onPressed: () {
                              Navigator.pushNamed(context, '/categorie_page');
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 16), // Espacement entre les lignes
                      // Deuxième ligne : Groupe et Épicerie
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange, // Couleur de fond
                              foregroundColor: Colors.white, // Couleur du texte
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                                vertical: 12.0,
                              ),
                            ),
                            child: const Text('Groupe'),
                            onPressed: () {
                              Navigator.pushNamed(context, '/groupe_page');
                            },
                          ),
                          ElevatedButton(
                            key: const Key('goCart'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple, // Couleur de fond
                              foregroundColor: Colors.white, // Couleur du texte
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                                vertical: 12.0,
                              ),
                            ),
                            child: const Text('Créer une liste d\'épicerie'),
                            onPressed: () {
                              Navigator.pushNamed(context, '/cart_page');
                            },
                          ),
                        ],
                      ),
                    ],
                  )
                  : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        key: const Key('goLogin'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue, // Couleur de fond
                          foregroundColor: Colors.white, // Couleur du texte
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24.0,
                            vertical: 12.0,
                          ),
                        ),
                        child: const Text('Login'),
                        onPressed: () {
                          Navigator.pushNamed(context, '/login');
                        },
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green, // Couleur de fond
                          foregroundColor: Colors.white, // Couleur du texte
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24.0,
                            vertical: 12.0,
                          ),
                        ),
                        child: const Text('Register'),
                        onPressed: () {
                          Navigator.pushNamed(context, '/register');
                        },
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
