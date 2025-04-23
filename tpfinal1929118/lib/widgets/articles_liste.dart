import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tpfinal1929118/widgets/article_card.dart';

class ArticleList extends StatelessWidget {
  const ArticleList({super.key});

  Future<List<Map<String, dynamic>>> fetchArticles() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('articles').get();

      // Fusion des doublons en un seul article avec une quantité
      final Map<String, Map<String, dynamic>> mergedArticles = {};
      for (var doc in snapshot.docs) {
        final name = doc['nom'] ?? 'Sans nom';
        final category = doc['categorie'] ?? 'Sans catégorie';
        final userAddArticle =
            doc['user_add_article'] ?? 'Inconnu'; // Récupère l'utilisateur

        if (mergedArticles.containsKey(name)) {
          mergedArticles[name]!['quantity'] += 1; // Incrémente la quantité
        } else {
          mergedArticles[name] = {
            'name': name,
            'category': category,
            'quantity': 1, // Initialise la quantité à 1
            'user_add_article': userAddArticle, // Ajoute l'utilisateur
          };
        }
      }

      return mergedArticles.values.toList();
    } catch (e) {
      debugPrint('Erreur lors de la récupération des articles : $e');
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FutureBuilder<List<Map<String, dynamic>>>(
        future: fetchArticles(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(
              child: Text('Erreur lors du chargement des articles.'),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucun article disponible.'));
          }

          final articles = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return ArticleCard(article: article, index: index);
            },
          );
        },
      ),
    );
  }
}
