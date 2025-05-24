import 'package:flutter/material.dart';
import 'package:tpfinal1929118/services/historique_service.dart';
import 'historique_list_tile.dart';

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
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/epicerie_complete');
            },
            child: const Text('Voir listes d\'épicerie complétées'),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<dynamic>>(
            future: _listesEpicerieFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Erreur : ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                  child: Text('Aucune liste d\'épicerie trouvée.'),
                );
              } else {
                final listesEpicerie = snapshot.data!;
                return ListView.builder(
                  key: const Key('historique_list'),
                  itemCount: listesEpicerie.length,
                  itemBuilder: (context, index) {
                    final liste = listesEpicerie[index];
                    final nomListe = liste['nomListe'] ?? 'Liste sans nom';
                    final articles = liste['articles'] as List<dynamic>? ?? [];

                    return HistoriqueListTile(
                      nomListe: nomListe,
                      articles: articles,
                    );
                  },
                );
              }
            },
          ),
        ),
      ],
    );
  }
}
