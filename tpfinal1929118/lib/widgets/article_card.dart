import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/cart_provider.dart';
import 'package:tpfinal1929118/services/article_service.dart';

class ArticleCard extends StatefulWidget {
  final Map<String, dynamic> article;
  final int index;

  const ArticleCard({super.key, required this.article, required this.index});

  @override
  State<ArticleCard> createState() => _ArticleCardState();
}

class _ArticleCardState extends State<ArticleCard> {
  int selectedQuantity = 1; // Quantité sélectionnée par défaut

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: BoxDecoration(
        color:
            widget.index % 2 == 0 ? Colors.blue.shade50 : Colors.green.shade50,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        title: Text(
          article['name'],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        onTap: () async {
          ArticleService().showArticleDetails(context, article['name']);
        },
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Catégorie: ${article['category']}',
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
            Text(
              'Quantité disponible: ${article['quantity']}',
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
            Text(
              'Ajouté par: ${article['user_add_article']}',
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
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
          width: 120,
          child: ElevatedButton(
            onPressed: () {
              final articleToAdd = {
                'name': widget.article['name'],
                'category': widget.article['category'],
                'quantity': selectedQuantity,
                'user_add_article': widget.article['user_add_article'],
              };

              // Ajoute l'article au panier via CartProvider
              Provider.of<CartProvider>(
                context,
                listen: false,
              ).addToCart(articleToAdd);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${selectedQuantity}x ${article['name']} ajouté(s) au panier.',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Ajouter', style: TextStyle(fontSize: 14)),
          ),
        ),
      ),
    );
  }
}
