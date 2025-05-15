import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/epicerie_complete_service.dart';

class EpicerieComplete extends StatelessWidget {
  const EpicerieComplete({super.key});

  @override
  Widget build(BuildContext context) {
    final epicerieService = EpicerieCompleteService();

    return Scaffold(
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: epicerieService.fetchListesEpicerieComplete(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucune liste trouvée.'));
          }

          final listes = snapshot.data!;

          return ListView.builder(
            itemCount: listes.length,
            itemBuilder: (context, index) {
              final liste = listes[index];
              final articles = liste['articles'] as List<dynamic>;
              final dateEpicerie =
                  liste['dateEpicerie'] is Timestamp
                      ? (liste['dateEpicerie'] as Timestamp).toDate()
                      : liste['dateEpicerie'];

              return ExpansionTile(
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(liste['nomListe']), // Nom de la liste
                    if (dateEpicerie != null)
                      Text(
                        dateEpicerie.toString().split(
                          ' ',
                        )[0], // Formate la date
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold, // Texte en gras
                          color: Colors.black, // Texte en noir
                        ),
                      ),
                  ],
                ),
                children:
                    articles.asMap().entries.map<Widget>((entry) {
                      final i = entry.key + 1;
                      final article = entry.value;
                      final dateAchat =
                          article['dateAchat'] is Timestamp
                              ? (article['dateAchat'] as Timestamp).toDate()
                              : article['dateAchat'];

                      return ListTile(
                        title: Text(
                          '$i- ${article['name']}',
                          style: const TextStyle(
                            color:
                                Colors
                                    .lightBlue, // Nom de l'article en bleu clair
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Catégorie: ${article['category']}'),
                            Text('Quantité: ${article['quantity']}'),
                            Row(
                              children: [
                                const Text(
                                  'Statut: ',
                                  style: TextStyle(
                                    color: Colors.amber, // "Statut" en jaune
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if ((article['statut'] as String)
                                        .toLowerCase() ==
                                    'acheté')
                                  const Text(
                                    'acheté',
                                    style: TextStyle(
                                      color: Colors.green, // "acheté" en vert
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                else if ((article['statut'] as String)
                                        .toLowerCase() ==
                                    'pas trouvé')
                                  const Text(
                                    'pas trouvé',
                                    style: TextStyle(
                                      color:
                                          Colors.red, // "pas trouvé" en rouge
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                else
                                  Text(
                                    article['statut'],
                                    style: const TextStyle(
                                      color:
                                          Colors
                                              .black, // Autres statuts en noir
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                              ],
                            ),
                            Text('Ajouté par: ${article['user_add_article']}'),
                            Text(
                              'Date d\'achat: ${dateAchat != null ? dateAchat.toString().split(' ')[0] : 'Inconnue'}',
                            ),
                          ],
                        ),
                      );
                    }).toList(),
              );
            },
          );
        },
      ),
    );
  }
}
