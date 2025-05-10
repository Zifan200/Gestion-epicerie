import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartService {
  Future<void> _createListeEpicerie(String userId) async {
    final docRef = FirebaseFirestore.instance.collection('users').doc(userId);
    final docSnapshot = await docRef.get();

    if (!docSnapshot.exists) {
      await docRef.set({
        'listesEpicerie':
            [], // Initialise une liste vide pour les listes d'épicerie
      });
    }
  }

  Future<void> addArticlesToListeEpicerieUser(
    List<Map<String, dynamic>> articles,
  ) async {
    try {
      // Vérifie si la liste d'articles est vide
      if (articles.isEmpty) {
        return; // Ne fait rien si la liste est vide
      }

      // Ajoute un champ 'statut' à chaque article
      for (var article in articles) {
        article['statut'] = 'En attente d\'achat'; // Valeur par défaut
      }

      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('Utilisateur non connecté.');
      }

      final userId = user.uid;

      // Crée la liste d'épicerie si elle n'existe pas
      await _createListeEpicerie(userId);

      // Récupère les listes existantes
      final docSnapshot =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(userId)
              .get();

      List<dynamic> listesEpicerie =
          docSnapshot.data()?['listesEpicerie'] ?? [];

      // Détermine le prochain numéro de liste
      int nextListNumber = listesEpicerie.length + 1;
      String nomListe = 'Liste $nextListNumber';

      // Ajoute une nouvelle liste avec son nom et ses articles
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'listesEpicerie': FieldValue.arrayUnion([
          {
            'nomListe': nomListe,
            'articles': articles, // Articles avec le champ 'statut'
          },
        ]),
      });
    } catch (e) {
      throw Exception('Erreur lors de l\'ajout des articles : $e');
    }
  }

  Future<void> addArticlesToListeEpicerieGroupe(
    List<Map<String, dynamic>> articles,
  ) async {
    try {
      // Vérifie si la liste d'articles est vide
      if (articles.isEmpty) {
        return; // Ne fait rien si la liste est vide
      }

      // Ajoute un champ 'statut' à chaque article
      for (var article in articles) {
        article['statut'] = 'En attente d\'achat'; // Valeur par défaut
      }

      // Récupère l'utilisateur connecté
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('Utilisateur non connecté.');
      }

      final userId = user.uid;

      // Récupère tous les groupes
      final groupesSnapshot =
          await FirebaseFirestore.instance.collection('groupes').get();

      // Filtre les groupes où l'utilisateur est membre
      final groupesUtilisateur =
          groupesSnapshot.docs.where((doc) {
            final membres = doc.data()['membres'] as List<dynamic>;
            return membres.any((membre) => membre['userId'] == userId);
          }).toList();

      if (groupesUtilisateur.isEmpty) {
        throw Exception('L\'utilisateur ne fait partie d\'aucun groupe.');
      }

      // Parcourt chaque groupe auquel l'utilisateur appartient
      for (var groupeDoc in groupesUtilisateur) {
        final groupeId = groupeDoc.id;

        // Référence au document du groupe
        final groupeDocRef = FirebaseFirestore.instance
            .collection('groupes')
            .doc(groupeId);

        // Récupère les données du groupe
        final groupeData = await groupeDocRef.get();

        // Initialise les listes d'épicerie si elles n'existent pas
        if (!groupeData.exists) {
          await groupeDocRef.set({
            'listesEpicerie':
                [], // Initialise une liste vide pour les listes d'épicerie
          });
        }
        // Récupère les listes existantes pour le groupe
        List<dynamic> listesEpicerie =
            groupeData.data()?['listesEpicerie'] ?? [];

        // Détermine le prochain numéro de liste
        int nextListNumber = listesEpicerie.length + 1;
        String nomListe = 'Liste $nextListNumber';

        // Ajoute une nouvelle liste avec son nom et ses articles
        await groupeDocRef.update({
          'listesEpicerie': FieldValue.arrayUnion([
            {
              'nomListe': nomListe,
              'articles': articles, // Articles avec le champ 'statut'
            },
          ]),
        });
      }
    } catch (e) {
      throw Exception('Erreur lors de l\'ajout des articles au groupe : $e');
    }
  }
}
