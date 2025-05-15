import 'package:flutter/material.dart';
import 'package:tpfinal1929118/services/article_service.dart';
import 'package:tpfinal1929118/widgets/article_card.dart';
import 'package:tpfinal1929118/widgets/article_filter.dart';

class ArticleList extends StatefulWidget {
  const ArticleList({super.key});

  @override
  State<ArticleList> createState() => _ArticleListState();
}

class _ArticleListState extends State<ArticleList> {
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FutureBuilder<List<Map<String, dynamic>>>(
        future: ArticleService().fetchArticles(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(
              child: Text('Erreur lors du chargement des articles.'),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucun article disponible.'));
          }

          final articles = snapshot.data!;
          final filteredArticles =
              selectedCategory == null
                  ? articles
                  : articles
                      .where((a) => a['category'] == selectedCategory)
                      .toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ArticleFilter(
                      selectedCategory: selectedCategory,
                      onCategorySelected: (value) {
                        setState(() {
                          selectedCategory = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: filteredArticles.length,
                  itemBuilder: (context, index) {
                    final article = filteredArticles[index];
                    return ArticleCard(article: article, index: index);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
