import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';
import 'package:tpfinal1929118/widgets/home_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Future<List<Map<String, dynamic>>> fetchArticles() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('articles').get();
      return snapshot.docs.map((doc) {
        return {
          'name': doc['name'] ?? 'Sans nom',
          'category': doc['categorie'] ?? 'Sans catégorie',
        };
      }).toList();
    } catch (e) {
      debugPrint('Erreur lors de la récupération des articles : $e');
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          DropdownButton<String>(
            icon: const Icon(Icons.more_vert),
            items: [
              DropdownMenuItem(
                value: user == null ? "login" : "logout",
                child: Row(
                  children: [
                    Icon(
                      user == null ? Icons.login : Icons.exit_to_app,
                      color: Colors.black,
                    ),
                    const SizedBox(width: 8),
                    Text(user == null ? "Login" : "Logout"),
                  ],
                ),
              ),
            ],
            onChanged: (item) async {
              if (item == "logout") {
                await FirebaseAuth.instance.signOut();
                Provider.of<MonProvider>(context, listen: false).setLogout();
                setState(() {});
              } else if (item == "login") {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
          ),
        ],
      ),
      body: HomeWidget(),
    );
  }
}
