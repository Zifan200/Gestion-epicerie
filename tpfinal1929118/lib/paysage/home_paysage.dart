import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';
import 'package:tpfinal1929118/widgets/articles_fetch.dart';

class HomePaysage extends StatelessWidget {
  const HomePaysage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = Provider.of<MonProvider>(context).loggedIn;
    final size = MediaQuery.of(context).size;
    final bool isLandscape = size.width > size.height;

    Widget buttonsLoggedIn() {
      if (isLandscape) {
        // En paysage, affiche tous les boutons sur une ligne avec un peu d'espacement
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: [
            bouton(
              'Créer un article',
              Colors.blue,
              () => Navigator.pushNamed(context, '/article_page'),
            ),
            bouton(
              'Créer une catégorie',
              Colors.green,
              () => Navigator.pushNamed(context, '/categorie_page'),
            ),
            bouton(
              'Groupe',
              Colors.orange,
              () => Navigator.pushNamed(context, '/groupe_page'),
            ),
            bouton(
              'Créer une liste d\'épicerie',
              Colors.purple,
              () => Navigator.pushNamed(context, '/cart_page'),
            ),
          ],
        );
      } else {
        // En portrait, garde la mise en colonnes comme avant
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                bouton(
                  'Créer un article',
                  Colors.blue,
                  () => Navigator.pushNamed(context, '/article_page'),
                ),
                bouton(
                  'Créer une catégorie',
                  Colors.green,
                  () => Navigator.pushNamed(context, '/categorie_page'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                bouton(
                  'Groupe',
                  Colors.orange,
                  () => Navigator.pushNamed(context, '/groupe_page'),
                ),
                bouton(
                  'Créer une liste d\'épicerie',
                  Colors.purple,
                  () => Navigator.pushNamed(context, '/cart_page'),
                ),
              ],
            ),
          ],
        );
      }
    }

    Widget buttonsNotLoggedIn() {
      if (isLandscape) {
        // En paysage, deux boutons côte à côte espacés
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            bouton(
              'Login',
              Colors.blue,
              () => Navigator.pushNamed(context, '/login'),
            ),
            const SizedBox(width: 16),
            bouton(
              'Register',
              Colors.green,
              () => Navigator.pushNamed(context, '/register'),
            ),
          ],
        );
      } else {
        // En portrait, deux boutons côte à côte avec spaceEvenly
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            bouton(
              'Login',
              Colors.blue,
              () => Navigator.pushNamed(context, '/login'),
            ),
            bouton(
              'Register',
              Colors.green,
              () => Navigator.pushNamed(context, '/register'),
            ),
          ],
        );
      }
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: isLoggedIn ? buttonsLoggedIn() : buttonsNotLoggedIn(),
        ),
        const Divider(),
        const ArticleFetch(),
      ],
    );
  }

  ElevatedButton bouton(String text, Color color, VoidCallback onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
