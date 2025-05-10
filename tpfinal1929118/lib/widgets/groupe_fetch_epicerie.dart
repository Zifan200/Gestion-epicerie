import 'package:flutter/material.dart';
import 'package:tpfinal1929118/services/groupe_service.dart';

class GroupeFetchEpicerie extends StatefulWidget {
  final String groupId;

  const GroupeFetchEpicerie({Key? key, required this.groupId})
    : super(key: key);

  @override
  State<GroupeFetchEpicerie> createState() => _GroupeFetchEpicerieState();
}

class _GroupeFetchEpicerieState extends State<GroupeFetchEpicerie> {
  late Future<List<dynamic>> _listesEpicerieFuture;

  @override
  void initState() {
    super.initState();
    _listesEpicerieFuture = GroupeService().fetchListeEpicerieGroupe(
      widget.groupId,
    );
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
                      articles.asMap().entries.map((entry) {
                        final articleIndex =
                            entry.key + 1; // Numérotation à partir de 1
                        final article = entry.value;
                        final name = article['name'] ?? 'Article inconnu';
                        final category =
                            article['category'] ?? 'Catégorie inconnue';
                        final quantity = article['quantity'] ?? 0;
                        final userAdd =
                            article['user_add_article'] ?? 'Inconnu';

                        return ListTile(
                          title: Text(
                            '$articleIndex- $name',
                          ), // Ajoute la numérotation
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
