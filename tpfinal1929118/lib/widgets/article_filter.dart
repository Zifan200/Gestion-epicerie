import 'package:flutter/material.dart';
import 'package:tpfinal1929118/services/article_service.dart';

class ArticleFilter extends StatefulWidget {
  final String? selectedCategory;
  final Function(String?) onCategorySelected;

  const ArticleFilter({
    Key? key,
    required this.selectedCategory,
    required this.onCategorySelected,
  }) : super(key: key);

  @override
  State<ArticleFilter> createState() => _ArticleFilterState();
}

class _ArticleFilterState extends State<ArticleFilter> {
  final ArticleService _articleService = ArticleService();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String>>(
      future: _articleService.fetchAllCategories(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox.shrink();
        }
        final categories = snapshot.data!;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.blueAccent, width: 1.5),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: widget.selectedCategory,
              icon: const Icon(Icons.arrow_drop_down, color: Colors.blueAccent),
              dropdownColor: Colors.white,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text(
                    'Toutes les catégories',
                    style: TextStyle(color: Colors.blueGrey),
                  ),
                ),
                ...categories.map(
                  (cat) => DropdownMenuItem(
                    value: cat,
                    child: Text(
                      cat,
                      style: const TextStyle(color: Colors.blueAccent),
                    ),
                  ),
                ),
              ],
              onChanged: widget.onCategorySelected,
            ),
          ),
        );
      },
    );
  }
}
