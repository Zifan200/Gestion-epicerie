import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Importez FirebaseAuth
import 'package:cloud_firestore/cloud_firestore.dart'; // Importez Firestore
import 'package:tpfinal1929118/model/articles.dart'; // Importez votre modèle Articles

class ArticleCreate extends StatefulWidget {
  const ArticleCreate({super.key});

  @override
  State<ArticleCreate> createState() => _ArticleCreateState();
}

class _ArticleCreateState extends State<ArticleCreate> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  String? _selectedCategory; // Variable pour stocker la catégorie sélectionnée
  final List<String> _categories = ['Fruit', 'Légume']; // Liste des catégories

  // Récupère le nom de l'utilisateur connecté
  String? _getCurrentUserName() {
    final User? user = FirebaseAuth.instance.currentUser;
    return user?.displayName ??
        'Utilisateur inconnu'; // Retourne le nom ou "Utilisateur inconnu"
  }

  Future<void> _createArticle() async {
    if (_formKey.currentState!.validate()) {
      // Crée une instance de l'article avec les données saisies
      final article = Articles(
        nom: _nameController.text.trim(),
        user_add_article:
            _getCurrentUserName(), // Utilise le nom de l'utilisateur connecté
        categorie: _selectedCategory,
      );

      try {
        // Enregistre l'article dans Firestore
        await FirebaseFirestore.instance.collection('articles').add({
          'nom': article.nom,
          'user_add_article': article.user_add_article,
          'categorie': article.categorie,
          'created_at': Timestamp.now(), // Ajoute un timestamp
        });

        // Affiche un message de succès
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Article enregistré avec succès !')),
        );

        // Réinitialise le formulaire après la création
        _formKey.currentState!.reset();
        _nameController.clear();
        setState(() {
          _selectedCategory = null;
        });
      } catch (e) {
        // Affiche un message d'erreur en cas de problème
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Erreur : $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer un article')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                    _categories.map((String category) {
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
                  child: const Text('Créer'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
