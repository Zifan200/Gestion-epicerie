import 'package:flutter/material.dart';
import 'package:tpfinal1929118/services/historique_service.dart';

class HistoriqueList extends StatefulWidget {
  const HistoriqueList({super.key});

  @override
  State<HistoriqueList> createState() => _HistoriqueListState();
}

class _HistoriqueListState extends State<HistoriqueList> {
  late Future<List<dynamic>> _listesEpicerieFuture;

  @override
  void initState() {
    super.initState();
    _listesEpicerieFuture = HistoriqueService().fetchHistoriqueEpicerie();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: _listesEpicerieFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Erreur : ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Aucune liste d\'épicerie trouvée.'));
        } else {
          final listesEpicerie = snapshot.data!;
          return ListView.builder(
            itemCount: listesEpicerie.length,
            itemBuilder: (context, index) {
              final liste = listesEpicerie[index];
              final nomListe = liste['nomListe'] ?? 'Liste sans nom';
              final articles = liste['articles'] as List<dynamic>? ?? [];

              return Card(
                margin: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 16.0,
                ),
                child: ExpansionTile(
                  title: Text(nomListe),
                  children:
                      articles.map((article) {
                        final name = article['name'] ?? 'Article inconnu';
                        final category =
                            article['category'] ?? 'Catégorie inconnue';
                        final quantity = article['quantity'] ?? 0;
                        final userAdd =
                            article['user_add_article'] ?? 'Inconnu';

                        return ListTile(
                          title: Text(name),
                          subtitle: Text(
                            'Catégorie : $category | Quantité : $quantity',
                          ),
                          trailing: Text('Ajouté par : $userAdd'),
                        );
                      }).toList(),
                ),
              );
            },
          );
        }
      },
    );
  }
}
