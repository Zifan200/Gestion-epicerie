import 'package:flutter/material.dart';
import 'package:tpfinal1929118/services/epicerie_complete_service.dart';
import 'package:tpfinal1929118/widgets/article_list_tile.dart';
import 'package:tpfinal1929118/widgets/epicerie_complete_button.dart';

class HistoriqueListTile extends StatefulWidget {
  final String nomListe;
  final List<dynamic> articles;

  const HistoriqueListTile({
    Key? key,
    required this.nomListe,
    required this.articles,
  }) : super(key: key);

  @override
  _HistoriqueListTileState createState() => _HistoriqueListTileState();
}

class _HistoriqueListTileState extends State<HistoriqueListTile> {
  late bool isButtonDisabled;

  @override
  void initState() {
    super.initState();
    _checkIfButtonShouldBeDisabled();
  }

  void _checkIfButtonShouldBeDisabled() {
    // Vérifie si un article a le statut "En attente d'achat"
    isButtonDisabled = widget.articles.any(
      (article) => article['statut'] == 'En attente d\'achat',
    );
  }

  void _updateArticleStatut(String name, String newStatut) async {
    setState(() {
      // Met à jour le statut localement
      final article = widget.articles.firstWhere(
        (article) => article['name'] == name,
      );
      article['statut'] = newStatut;
    });

    // Recalcule si le bouton doit être désactivé
    _checkIfButtonShouldBeDisabled();
  }

  @override
  Widget build(BuildContext context) {
    final epicerieService = EpicerieCompleteService();

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: ExpansionTile(
        key: const Key('historique_list'),
        title: Text(widget.nomListe),
        children: [
          ...widget.articles.asMap().entries.map((entry) {
            final int index = entry.key + 1;
            final article = entry.value;

            return ArticleListTile(
              index: index,
              article: article,
              nomListe: widget.nomListe,
              epicerieService: epicerieService,
              onUpdateStatut: _updateArticleStatut,
            );
          }).toList(),
          EpicerieCompleteButton(
            key: const Key('completerButton'),
            isButtonDisabled: isButtonDisabled,
            articles: widget.articles,
            nomListe: widget.nomListe,
            onComplete: () {
              setState(() {
                _checkIfButtonShouldBeDisabled();
              });
            },
          ),
        ],
      ),
    );
  }
}
