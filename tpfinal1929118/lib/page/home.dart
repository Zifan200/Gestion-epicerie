import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/paysage/home_paysage.dart';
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
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          isLoggedIn
              ? 'Welcome, ${displayName ?? "User"}!'
              : 'Welcome! Please log in.',
          style: const TextStyle(fontSize: 20, color: Colors.white),
        ),
        actions: [
          if (isLoggedIn)
            IconButton(
              icon: const Icon(
                Icons.shopping_cart,
                size: 28,
                color: Colors.black,
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/historique_page');
              },
            ),
          if (isLoggedIn)
            IconButton(
              icon: const Icon(Icons.logout, size: 28, color: Colors.black),
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Provider.of<MonProvider>(context, listen: false).setLogout();
                Navigator.pushReplacementNamed(context, '/home');
              },
            ),
        ],
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          if (orientation == Orientation.landscape) {
            // Mode paysage
            return const HomePaysage();
          } else {
            // Mode portrait
            return const HomeWidget();
          }
        },
      ),
    );
  }
}
