import 'dart:convert';

import 'package:barcode_scan2/gen/protos/protos.pbenum.dart';
import 'package:barcode_scan2/platform_wrapper.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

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

  Future<void> addArticleScan(BuildContext context, String code) async {
    final url = 'https://world.openfoodfacts.org/api/v0/product/$code.json';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == 1) {
        // Produit trouvé
        final product = data['product'];
        final article = {
          'nom': product['product_name'] ?? 'Sans nom',
          'categorie':
              (product['categories_tags'] != null &&
                      product['categories_tags'].isNotEmpty)
                  ? product['categories_tags'][0].toString().replaceAll(
                    'en:',
                    '',
                  )
                  : 'Sans catégorie',
          'quantity': 1,
          'code': code,
          'user_add_article':
              FirebaseAuth.instance.currentUser?.displayName ?? 'Inconnu',
          'image_url': product['image_url'] ?? '', // <-- Ajout de l'image
          'nutrition':
              product['nutriments'] != null
                  ? jsonEncode(product['nutriments'])
                  : '',
        };
        await FirebaseFirestore.instance.collection('articles').add(article);

        showArticleInfoDialog(context, article);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Article ajouté : ${article['name']}')),
        );
      } else {
        // Produit non trouvé, demande à l'utilisateur d'entrer les infos
        _showManualInputDialog(context, code);
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Erreur réseau lors de la recherche du produit.'),
        ),
      );
    }
  }

  void showArticleInfoDialog(
    BuildContext context,
    Map<String, dynamic> article,
  ) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(article['nom'] ?? 'Sans nom'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Catégories: ${article['categorie'] ?? 'Non spécifiée'}',
                  ),
                  const SizedBox(height: 8),
                  if (article['image_url'] != null &&
                      article['image_url'].toString().isNotEmpty)
                    Image.network(
                      article['image_url'],
                      height: 220,
                      errorBuilder:
                          (context, error, stackTrace) =>
                              const Icon(Icons.image_not_supported),
                    ),
                  if (article['image_url'] == null ||
                      article['image_url'].toString().isEmpty)
                    const Text('Aucune image disponible'),
                  const SizedBox(height: 8),
                  if (article['nutrition'] != null &&
                      article['nutrition'].toString().isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Information nutritive:'),
                        ..._parseNutrition(article['nutrition']),
                      ],
                    )
                  else
                    const Text('Information nutritive: Non disponible'),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Fermer'),
              ),
            ],
          ),
    );
  }

  /// Fonction utilitaire pour parser et afficher la nutrition proprement
  List<Widget> _parseNutrition(dynamic nutrition) {
    try {
      final Map<String, dynamic> nutriments =
          nutrition is String
              ? Map<String, dynamic>.from(jsonDecode(nutrition))
              : Map<String, dynamic>.from(nutrition);
      return nutriments.entries
          .map((e) => Text('${e.key}: ${e.value}'))
          .toList();
    } catch (e) {
      // Si ce n'est pas du JSON, afficher tel quel
      return [Text(nutrition.toString())];
    }
  }

  Future<void> showArticleDetails(BuildContext context, String name) async {
    final doc =
        await FirebaseFirestore.instance
            .collection('articles')
            .where('nom', isEqualTo: name)
            .limit(1)
            .get();

    if (doc.docs.isNotEmpty && doc.docs.first.data().containsKey('code')) {
      ArticleService().showArticleInfoDialog(context, {
        ...doc.docs.first.data(),
        'id': doc.docs.first.id,
      });
    }
  }

  void _showManualInputDialog(BuildContext context, String code) {
    final nameController = TextEditingController();
    final categoryController = TextEditingController();
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Produit non trouvé'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Code : $code'),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nom du produit',
                  ),
                ),
                TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(labelText: 'Catégorie'),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                  final article = {
                    'nom': nameController.text,
                    'categorie': categoryController.text,
                    'quantity': 1,
                    'code': code,
                    'user_add_article':
                        FirebaseAuth.instance.currentUser?.email ?? 'Inconnu',
                  };
                  await FirebaseFirestore.instance
                      .collection('articles')
                      .add(article);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Article ajouté manuellement'),
                    ),
                  );
                },
                child: const Text('Ajouter'),
              ),
            ],
          ),
    );
  }
}
