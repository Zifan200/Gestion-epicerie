import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _cartItems = [];
  List<Map<String, dynamic>> get cartItems => _cartItems;

  void addToCart(Map<String, dynamic> article) {
    try {
      final existingItem = _cartItems.firstWhere(
        (item) => item['name'] == article['name'],
      );

      // Si l'article existe déjà, augmente la quantité
      existingItem['quantity'] += article['quantity'];
    } catch (e) {
      // Si aucun article n'est trouvé, ajoute l'article au panier
      _cartItems.add(article);
    }

    notifyListeners(); // Notifie les widgets écoutant les changements
  }

  void removeFromCart(Map<String, dynamic> article) {
    _cartItems.remove(article);
    notifyListeners(); // Notifie les widgets écoutant les changements
  }

  void reorderCartItems(int oldIndex, int newIndex) {
    final item = _cartItems.removeAt(oldIndex);
    _cartItems.insert(newIndex, item);
    notifyListeners(); // Notifie les widgets écoutant les changements
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
