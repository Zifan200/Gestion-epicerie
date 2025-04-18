import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/model/articles.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';

class ArticleCreate extends StatefulWidget {
  const ArticleCreate({super.key});

  @override
  State<ArticleCreate> createState() => _ArticleCreateState();
}

class _ArticleCreateState extends State<ArticleCreate> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  String? _selectedCategory;

  // Récupère le nom de l'utilisateur connecté
  String? _getCurrentUserName() {
    final User? user = FirebaseAuth.instance.currentUser;
    return user?.displayName ?? 'Utilisateur inconnu';
  }

  // Crée un article et l'enregistre dans Firestore
  Future<void> _createArticle() async {
    if (_formKey.currentState!.validate()) {
      final article = Articles(
        nom: _nameController.text.trim(),
        user_add_article: _getCurrentUserName(),
        categorie: _selectedCategory,
      );

      try {
        await FirebaseFirestore.instance.collection('articles').add({
          'nom': article.nom,
          'user_add_article': article.user_add_article,
          'categorie': article.categorie,
          'created_at': Timestamp.now(),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Article enregistré avec succès !')),
        );

        _formKey.currentState!.reset();
        _nameController.clear();
        setState(() {
          _selectedCategory = null;
        });
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Erreur : $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = Provider.of<MonProvider>(context).categories;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            const Text('Nom de l\'article', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Entrez le nom de l\'article',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer un nom';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            const Text('Catégorie', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              hint: const Text('Sélectionnez une catégorie'),
              items:
                  categories.map((String category) {
                    return DropdownMenuItem<String>(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedCategory = newValue;
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez sélectionner une catégorie';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: _createArticle,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                child: const Text(
                  'Créer',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
