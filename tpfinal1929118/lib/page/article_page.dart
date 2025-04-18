import 'package:flutter/material.dart';
import 'package:tpfinal1929118/widgets/article_create.dart';
import '../widgets/login_form.dart';

class ArticlePage extends StatelessWidget {
  const ArticlePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(16.0),
        color: Colors.purple,
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Padding(
            padding: EdgeInsets.all(16.0),
            child: ArticleCreate(), // Utilisation du formulaire séparé
          ),
        ),
      ),
    );
  }
}
