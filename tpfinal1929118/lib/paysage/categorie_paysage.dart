import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';
import 'package:tpfinal1929118/widgets/categorie_create.dart';

class CategoriePaysage extends StatelessWidget {
  const CategoriePaysage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = Provider.of<MonProvider>(context).categories;
    final size = MediaQuery.of(context).size;
    final bool isLandscape = size.width > size.height;

    Widget listeCategories = Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListView.builder(
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.symmetric(
                vertical: 4.0,
                horizontal: 8.0,
              ),
              child: ListTile(
                title: Text(
                  categories[index],
                  style: const TextStyle(color: Colors.black87),
                ),
                leading: const Icon(Icons.category, color: Colors.blueAccent),
              ),
            );
          },
        ),
      ),
    );

    Widget boutonAjouter = SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const Dialog(child: CategorieCreate()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          textStyle: const TextStyle(fontSize: 16),
        ),
        child: const Text(
          'Ajouter une catégorie',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Liste des catégories',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          isLandscape
              ? Expanded(
                child: Row(
                  children: [
                    // Liste de catégories (gauche)
                    Expanded(flex: 3, child: listeCategories),
                    const SizedBox(width: 16),
                    // Bouton d'ajout (droite)
                    Expanded(
                      flex: 1,
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: boutonAjouter,
                      ),
                    ),
                  ],
                ),
              )
              : Column(
                children: [
                  listeCategories,
                  const SizedBox(height: 16),
                  boutonAjouter,
                ],
              ),
        ],
      ),
    );
  }
}
