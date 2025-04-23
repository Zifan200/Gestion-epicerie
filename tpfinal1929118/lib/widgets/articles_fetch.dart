import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';
import 'package:tpfinal1929118/widgets/articles_liste.dart';

class ArticleFetch extends StatelessWidget {
  const ArticleFetch({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = Provider.of<MonProvider>(context).loggedIn;

    if (!isLoggedIn) {
      // Si l'utilisateur n'est pas connecté
      return const Center(
        child: Text(
          'Veuillez vous connecter pour voir la liste des articles.',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      );
    }

    // Si l'utilisateur est connecté, afficher la liste des articles
    return const ArticleList();
  }
}
