import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MonProvider extends ChangeNotifier {
  // Gestion de l'état de connexion
  bool _loggedIn = false;

  bool get loggedIn => _loggedIn;

  bool get isLoggedIn =>
      _loggedIn; // Getter pour vérifier si l'utilisateur est connecté

  void setLogin() {
    _loggedIn = true;
    notifyListeners(); // Notifie les widgets écoutant ce changement
  }

  void setLogout() {
    _loggedIn = false;
    notifyListeners(); // Notifie les widgets écoutant ce changement
  }

  // Gestion de la liste des catégories
  final List<String> _categories = ['Fruit', 'Légume'];

  List<String> get categories =>
      List.unmodifiable(_categories); // Liste immuable

  // Récupère les catégories depuis Firestore
  Future<void> fetchCategories() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('categories').get();
      for (var doc in snapshot.docs) {
        final category = doc['name'];
        if (!_categories.contains(category)) {
          _categories.add(
            category,
          ); // Ajoute uniquement les nouvelles catégories
        }
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Erreur lors de la récupération des catégories : $e');
    }
  }

  // Ajoute une nouvelle catégorie dans Firestore et localement
  Future<void> addCategorie(String categorie) async {
    if (categorie.isEmpty) {
      throw Exception('Le nom de la catégorie ne peut pas être vide.');
    }

    final newCategorie =
        categorie.trim().toLowerCase(); // Convertit en minuscule

    // Vérifie si la catégorie existe déjà (case-insensitive)
    if (_categories.any(
      (existingCategorie) => existingCategorie.toLowerCase() == newCategorie,
    )) {
      throw Exception('Cette catégorie existe déjà.');
    }

    try {
      await FirebaseFirestore.instance.collection('categories').add({
        'name': categorie,
      });
      _categories.add(categorie); // Ajoute la catégorie avec sa casse d'origine
      notifyListeners();
    } catch (e) {
      throw Exception('Erreur lors de l\'ajout de la catégorie : $e');
    }
  }
}
