import 'package:flutter/material.dart';
import 'package:tpfinal1929118/page/scan_page.dart';
import 'package:tpfinal1929118/services/article_service.dart';
import 'package:tpfinal1929118/widgets/article_create.dart';

class ArticlePage extends StatelessWidget {
  const ArticlePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créer un article'),
        centerTitle: true,
        backgroundColor: Colors.purple, // Couleur de l'AppBar
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), // Icône pour retourner en arrière
          onPressed: () {
            Navigator.of(context).pop(); // Retourne à la page précédente
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ScanPage()),
              );
            },
          ),
        ],
      ),
      body: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(16.0),
        color: Colors.purple[50], // Couleur d'arrière-plan douce
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white, // Couleur de fond
            borderRadius: BorderRadius.circular(16), // Coins arrondis
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1), // Ombre légère
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Créer un article',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple, // Couleur du titre
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const ArticleCreate(), // Utilisation du formulaire séparé
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
