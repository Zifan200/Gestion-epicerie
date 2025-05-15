import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class ArticleService {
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

  Future<List<String>> fetchCategories() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('categories').get();
      return snapshot.docs
          .map((doc) => doc['name'] as String)
          .where((name) => name.isNotEmpty)
          .toList();
    } catch (e) {
      debugPrint('Erreur lors de la récupération des catégories : $e');
      return [];
    }
  }

  Future<List<String>> fetchAllCategories() async {
    final categoriesFromCollection = await fetchCategories();
    final articles = await fetchArticles();
    final categoriesFromArticles =
        articles
            .map((a) => a['category'] as String?)
            .where((c) => c != null && c.isNotEmpty)
            .cast<String>()
            .toSet();
    final allCategories =
        <String>{
          ...categoriesFromCollection,
          ...categoriesFromArticles,
        }.toList();
    allCategories.sort();
    return allCategories;
  }
}
