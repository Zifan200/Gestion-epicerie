import 'package:flutter/material.dart';

class ArticleCard extends StatefulWidget {
  final Map<String, dynamic> article;

  const ArticleCard({super.key, required this.article});

  @override
  State<ArticleCard> createState() => _ArticleCardState();
}

class _ArticleCardState extends State<ArticleCard> {
  int selectedQuantity = 1; // Quantité sélectionnée par défaut

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        title: Text(
          article['name'],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Catégorie: ${article['category']}'),
            Text('Quantité disponible: ${article['quantity']}'),
            if (article['quantity'] > 1)
              Row(
                children: [
                  const Text('Choisir la quantité: '),
                  DropdownButton<int>(
                    value: selectedQuantity,
                    items: List.generate(
                      article['quantity'],
                      (i) => DropdownMenuItem(
                        value: i + 1,
                        child: Text('${i + 1}'),
                      ),
                    ),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedQuantity = value;
                        });
                      }
                    },
                  ),
                ],
              ),
          ],
        ),
        trailing: SizedBox(
          width: 100, // Réduit la largeur du bouton
          child: ElevatedButton(
            onPressed: () {
              // Action pour ajouter au panier avec la quantité sélectionnée
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${selectedQuantity}x ${article['name']} ajouté(s) au panier.',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: const Text(
              'Ajouter',
              style: TextStyle(fontSize: 14), // Réduit la taille du texte
            ),
          ),
        ),
      ),
    );
  }
}
