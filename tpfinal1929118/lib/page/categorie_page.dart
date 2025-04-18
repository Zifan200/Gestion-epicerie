import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';
import 'package:tpfinal1929118/widgets/categorie_create.dart';

class CategoriePage extends StatelessWidget {
  const CategoriePage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = Provider.of<MonProvider>(context).categories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Page des catégories'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent, // Couleur de l'AppBar
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Liste des catégories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent, // Couleur du titre
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: ListView.builder(
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: Colors.white, // Couleur de fond des cartes
                      margin: const EdgeInsets.symmetric(
                        vertical: 4.0,
                        horizontal: 8.0,
                      ),
                      child: ListTile(
                        title: Text(
                          categories[index],
                          style: const TextStyle(
                            color: Colors.black87, // Couleur du texte
                          ),
                        ),
                        leading: const Icon(
                          Icons.category,
                          color: Colors.blueAccent, // Couleur de l'icône
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => const Dialog(child: CategorieCreate()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent, // Couleur du bouton
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                textStyle: const TextStyle(fontSize: 16),
              ),
              child: const Text(
                'Ajouter une catégorie',
                style: TextStyle(
                  color: Colors.white,
                ), // Couleur du texte du bouton
              ),
            ),
          ],
        ),
      ),
    );
  }
}
