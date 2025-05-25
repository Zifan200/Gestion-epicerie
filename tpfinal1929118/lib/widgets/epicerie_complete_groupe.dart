import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EpicerieCompleteGroupe extends StatefulWidget {
  final String groupId;

  const EpicerieCompleteGroupe({Key? key, required this.groupId})
    : super(key: key);

  @override
  State<EpicerieCompleteGroupe> createState() => _EpicerieCompleteGroupeState();
}

class _EpicerieCompleteGroupeState extends State<EpicerieCompleteGroupe> {
  late Future<List<dynamic>> _listesEpicerieFuture;

  @override
  void initState() {
    super.initState();
    _listesEpicerieFuture = fetchListesEpicerieCompleteGroupe(widget.groupId);
  }

  // Récupère toutes les listesEpicerieComplete du groupe sélectionné
  Future<List<dynamic>> fetchListesEpicerieCompleteGroupe(
    String groupId,
  ) async {
    // Si groupId est fourni, on utilise le comportement actuel
    if (groupId.isNotEmpty) {
      final doc =
          await FirebaseFirestore.instance
              .collection('groupes')
              .doc(groupId)
              .get();
      final data = doc.data();
      if (data == null || data['listesEpicerieComplete'] == null) return [];
      return data['listesEpicerieComplete'] as List<dynamic>;
    }

    // Sinon, on récupère tous les groupes du user connecté
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return [];

    final userDoc =
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
    final userData = userDoc.data();
    if (userData == null || userData['groupIds'] == null) return [];

    final List<dynamic> groupIds = userData['groupIds'];
    List<dynamic> allListes = [];

    for (final gid in groupIds) {
      final groupDoc =
          await FirebaseFirestore.instance.collection('groupes').doc(gid).get();
      final groupData = groupDoc.data();
      if (groupData != null && groupData['listesEpicerieComplete'] != null) {
        allListes.addAll(groupData['listesEpicerieComplete'] as List<dynamic>);
      }
    }
    return allListes;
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
              final articles = liste['articles'] as List<dynamic>? ?? [];
              final nomListe = liste['nomListe'] ?? 'Liste ${index + 1}';
              return Card(
                margin: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 16.0,
                ),
                child: ExpansionTile(
                  title: Text(nomListe),
                  children:
                      articles.asMap().entries.map((entry) {
                        final articleIndex = entry.key + 1;
                        final article = entry.value;
                        final name = article['name'] ?? 'Article inconnu';
                        final category =
                            article['category'] ?? 'Catégorie inconnue';
                        final quantity = article['quantity'] ?? 0;
                        final userAdd =
                            article['user_add_article'] ?? 'Inconnu';
                        final statut = article['statut'] ?? '';
                        final dateAchat =
                            article['dateAchat'] is DateTime
                                ? article['dateAchat']
                                : (article['dateAchat'] is String
                                    ? DateTime.tryParse(article['dateAchat'])
                                    : null);

                        return ListTile(
                          title: Text(
                            '$articleIndex- $name',
                            style: const TextStyle(
                              color: Colors.lightBlue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Catégorie : $category | Quantité : $quantity',
                              ),
                              Row(
                                children: [
                                  const Text(
                                    'Statut: ',
                                    style: TextStyle(
                                      color: Colors.amber,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  if ((statut as String).toLowerCase() ==
                                      'acheté')
                                    const Text(
                                      'acheté',
                                      style: TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )
                                  else if ((statut).toLowerCase() ==
                                      'pas trouvé')
                                    const Text(
                                      'pas trouvé',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )
                                  else
                                    Text(
                                      statut,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                ],
                              ),
                              Text('Ajouté par : $userAdd'),
                              Text(
                                'Date d\'achat: ${dateAchat != null ? dateAchat.toString().split(' ')[0] : 'Inconnue'}',
                              ),
                            ],
                          ),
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
