import 'package:flutter/material.dart';
import 'package:tpfinal1929118/widgets/article_create.dart';

class Article extends StatelessWidget {
  const Article({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(16.0),
      color: Colors.purple[50], // Couleur d'arrière-plan douce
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Créer un article',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.purple, // Couleur du titre
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            ArticleCreate(), // Utilisation du formulaire séparé
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
