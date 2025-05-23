import 'package:flutter/material.dart';
import 'package:tpfinal1929118/page/scan_page.dart';
import 'package:tpfinal1929118/widgets/article_create.dart';

class ArticlePaysage extends StatelessWidget {
  const ArticlePaysage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isLandscape = size.width > size.height;

    Widget contenu = Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white, // Couleur de fond
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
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
              color: Colors.purple,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const ArticleCreate(),
          const SizedBox(height: 16),
        ],
      ),
    );

    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(16.0),
        color: Colors.purple[50],
        child:
            isLandscape
                ? SingleChildScrollView(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: 600, // Limite la largeur pour un bon rendu
                      ),
                      child: contenu,
                    ),
                  ),
                )
                : contenu,
      ),
    );
  }
}
