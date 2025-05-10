import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';
import 'package:tpfinal1929118/widgets/home_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;
    final String? displayName = user?.displayName;
    final bool isLoggedIn = Provider.of<MonProvider>(context).loggedIn;

    return Scaffold(
      backgroundColor: Colors.grey.shade200, // Couleur de fond de la page
      appBar: AppBar(
        backgroundColor: Colors.blue, // Couleur de la barre d'application
        title: Text(
          isLoggedIn
              ? 'Welcome, ${displayName ?? "User"}!'
              : 'Welcome! Please log in.',
          style: const TextStyle(
            fontSize: 20,
            color: Colors.white,
          ), // Couleur du texte
        ),
        actions: [
          if (isLoggedIn) // Affiche l'icône de panier uniquement si connecté
            IconButton(
              icon: const Icon(
                Icons.shopping_cart,
                size: 28,
                color: Colors.black, // Couleur de l'icône
              ),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/historique_page',
                ); // Navigue vers la page du panier
              },
            ),
          if (isLoggedIn) // Affiche le bouton Logout uniquement si connecté
            IconButton(
              icon: const Icon(
                Icons.logout, // Icône de déconnexion
                size: 28,
                color: Colors.black, // Couleur de l'icône
              ),
              onPressed: () async {
                await FirebaseAuth.instance.signOut(); // Déconnexion Firebase
                Provider.of<MonProvider>(
                  context,
                  listen: false,
                ).setLogout(); // Met à jour le provider
                Navigator.pushReplacementNamed(
                  context,
                  '/home',
                ); // Redirige vers la page d'accueil
              },
            ),
        ],
      ),
      body: const HomeWidget(), // Contenu principal déplacé dans HomeWidget
    );
  }
}
