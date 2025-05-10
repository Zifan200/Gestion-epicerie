import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EpicerieComplete extends StatelessWidget {
  const EpicerieComplete({super.key});

  Future<List<dynamic>> fetchListeEpicerieComplete() async {
    try {
      // Récupère l'utilisateur connecté
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('Utilisateur non connecté.');
      }

      // Récupère les données de Firestore
      final docSnapshot =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .get();

      // Retourne la liste des épiceries complètes
      return docSnapshot.data()?['listesEpicerieComplete'] ?? [];
    } catch (e) {
      throw Exception('Erreur lors de la récupération des données : $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<dynamic>>(
        future: fetchListeEpicerieComplete(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('Aucune épicerie complète trouvée.'),
            );
          } else {
            final listesEpicerieComplete = snapshot.data!;
            return ListView.builder(
              itemCount: listesEpicerieComplete.length,
              itemBuilder: (context, index) {
                final article = listesEpicerieComplete[index];
                final name = article['name'] ?? 'Article inconnu';
                final category = article['category'] ?? 'Catégorie inconnue';
                final quantity = article['quantity'] ?? 0;
                final dateAchat =
                    article['Date/heure de l\'achat'] ?? 'Inconnue';

                return Card(
                  margin: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 16.0,
                  ),
                  child: ListTile(
                    title: Text(name),
                    subtitle: Text(
                      'Catégorie : $category | Quantité : $quantity\nDate/heure de l\'achat : $dateAchat',
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
