import 'package:flutter/material.dart';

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

  void addCategorie(String categorie) {
    if (categorie.isEmpty) {
      throw Exception('Le nom de la catégorie ne peut pas être vide.');
    }

    final newCategorie = categorie.trim();

    if (_categories.contains(newCategorie)) {
      throw Exception('Cette catégorie existe déjà.');
    }

    _categories.add(newCategorie);
    notifyListeners(); // Notifie les widgets écoutant ce changement
  }
}
