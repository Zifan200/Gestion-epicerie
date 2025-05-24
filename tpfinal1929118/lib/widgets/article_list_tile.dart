import 'package:flutter/material.dart';
import 'package:tpfinal1929118/services/epicerie_complete_service.dart';

class ArticleListTile extends StatelessWidget {
  final int index;
  final Map<String, dynamic> article;
  final String nomListe;
  final EpicerieCompleteService epicerieService;
  final Function(String name, String newStatut) onUpdateStatut;

  const ArticleListTile({
    Key? key,
    required this.index,
    required this.article,
    required this.nomListe,
    required this.epicerieService,
    required this.onUpdateStatut,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final name = article['name'] ?? 'Article inconnu';
    final category = article['category'] ?? 'Catégorie inconnue';
    final quantity = article['quantity'] ?? 0;
    final userAdd = article['user_add_article'] ?? 'Inconnu';

    String statut = article['statut'] ?? 'Statut inconnu';
    Color statutColor =
        statut == 'acheté'
            ? Colors.green
            : (statut == 'pas trouvé' ? Colors.red : Colors.black);

    return StatefulBuilder(
      builder: (context, setState) {
        return ListTile(
          title: Text('$index- $name'),
          subtitle: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Catégorie : $category | Quantité : $quantity\nStatut : $statut',
                  style: TextStyle(color: statutColor),
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.red),
                    onPressed: () async {
                      setState(() {
                        statut = 'pas trouvé';
                        statutColor = Colors.red;
                      });
                      await epicerieService.updateStatutByNomListe(
                        nomListe,
                        name,
                        'pas trouvé',
                      );
                      onUpdateStatut(name, 'pas trouvé');
                    },
                  ),
                  IconButton(
                    key: const Key('choixBouton'),
                    icon: const Icon(Icons.check, color: Colors.green),
                    onPressed: () async {
                      setState(() {
                        statut = 'acheté';
                        statutColor = Colors.green;
                      });
                      await epicerieService.updateStatutByNomListe(
                        nomListe,
                        name,
                        'acheté',
                      );
                      onUpdateStatut(name, 'acheté');
                    },
                  ),
                ],
              ),
            ],
          ),
          trailing: Text('Ajouté par : $userAdd'),
        );
      },
    );
  }
}
