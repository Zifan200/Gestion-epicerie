import 'package:flutter/material.dart';
import 'package:tpfinal1929118/services/groupe_service.dart';
import 'package:tpfinal1929118/widgets/historique_list_tile.dart';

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
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/epicerie_complete_groupe',
                  arguments:
                      widget.groupId, // <-- passage correct de l'argument
                );
              },
              child: const Text('Voir listes épiceries complétées'),
            ),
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
