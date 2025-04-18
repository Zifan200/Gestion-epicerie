import 'package:flutter/material.dart';

class MonProvider extends ChangeNotifier {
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
}
