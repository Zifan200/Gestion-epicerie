import 'package:flutter/material.dart';
import 'package:tpfinal1929118/services/epicerie_complete_service.dart';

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
    final epicerieService =
        EpicerieCompleteService(); // Crée une instance de la classe

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: ExpansionTile(
        title: Text(widget.nomListe),
        children: [
          ...widget.articles.asMap().entries.map((entry) {
            final int index = entry.key; // Récupère l'index de l'article
            final article = entry.value; // Récupère l'article correspondant
            final name = article['name'] ?? 'Article inconnu';
            final category = article['category'] ?? 'Catégorie inconnue';
            final quantity = article['quantity'] ?? 0;
            final userAdd = article['user_add_article'] ?? 'Inconnu';

            // Statut dynamique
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
                              // Appelle la méthode pour mettre à jour Firebase
                              await epicerieService.updateStatutByNomListe(
                                widget.nomListe, // Utilise le nom de la liste
                                name, // Nom de l'article
                                'pas trouvé', // Nouveau statut
                              );
                              _updateArticleStatut(name, 'pas trouvé');
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.check, color: Colors.green),
                            onPressed: () async {
                              setState(() {
                                statut = 'acheté';
                                statutColor = Colors.green;
                              });
                              // Appelle la méthode pour mettre à jour Firebase
                              await epicerieService.updateStatutByNomListe(
                                widget.nomListe, // Utilise le nom de la liste
                                name, // Nom de l'article
                                'acheté', // Nouveau statut
                              );
                              _updateArticleStatut(name, 'acheté');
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
          }).toList(),
          // Ajout du bouton bleu
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // Couleur du bouton
                ),
                onPressed:
                    isButtonDisabled
                        ? null // Désactive le bouton si nécessaire
                        : () {
                          // Action à effectuer lorsque le bouton est pressé
                          print(
                            'Complété l\'achat pour la liste ${widget.nomListe}',
                          );
                        },
                child: const Text(
                  'Complété l\'achat',
                  style: TextStyle(color: Colors.white), // Couleur du texte
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
