import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EpicerieCompleteService {
  Future<void> updateStatutByNomListe(
    String nomListe,
    String articleName,
    String newStatut,
  ) async {
    try {
      final userId =
          FirebaseAuth
              .instance
              .currentUser!
              .uid; // ID de l'utilisateur connecté

      // Référence au document de l'utilisateur
      final docRef = FirebaseFirestore.instance.collection('users').doc(userId);

      // Récupère les données actuelles
      final docSnapshot = await docRef.get();
      if (!docSnapshot.exists) {
        throw Exception(
          'Le document listesEpicerie n\'existe pas pour cet utilisateur.',
        );
      }

      // Récupère la liste actuelle des listes d'épicerie
      final List<dynamic> listesEpicerie =
          docSnapshot.data()?['listesEpicerie'] ?? [];

      // Parcourt les listes pour trouver la liste avec le nomListe correspondant
      final List<dynamic> updatedListesEpicerie =
          listesEpicerie.map((liste) {
            if (liste['articles'] != null && liste['nomListe'] == nomListe) {
              // Met à jour le statut de l'article correspondant dans la liste "articles"
              final List<dynamic> updatedArticles =
                  (liste['articles'] as List<dynamic>).map((article) {
                    if (article['name'] == articleName) {
                      return {
                        ...article,
                        'statut': newStatut, // Met à jour le statut
                      };
                    }
                    return article;
                  }).toList();

              // Retourne la liste mise à jour avec les articles modifiés
              return {...liste, 'articles': updatedArticles};
            }
            return liste; // Retourne la liste inchangée si ce n'est pas la bonne
          }).toList();

      // Met à jour Firestore avec les listes modifiées
      await docRef.update({'listesEpicerie': updatedListesEpicerie});
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour du statut : $e');
    }
  }

  Future<void> saveListeEpicerieCompleteUser(
    String userId,
    List<Map<String, dynamic>> articles,
  ) async {
    try {
      // Ajoute la date de l'épicerie au niveau de la liste
      final DateTime dateEpicerie = DateTime.now();

      // Ajoute la date et l'heure actuelles à chaque article
      final articlesAvecDate =
          articles.map((article) {
            return {
              ...article,
              'Date/heure de l\'achat':
                  DateTime.now(), // Ajoute la date et l'heure pour chaque article
            };
          }).toList();

      // Référence au document de l'utilisateur
      final docRef = FirebaseFirestore.instance.collection('users').doc(userId);

      // Récupère les données actuelles
      final docSnapshot = await docRef.get();
      if (!docSnapshot.exists) {
        // Si le document n'existe pas, crée une structure initiale
        await docRef.set({'listesEpicerieComplete': []});
      }

      // Ajoute une nouvelle liste avec les articles
      final Map<String, dynamic> nouvelleListe = {
        'articles': articlesAvecDate,
        'dateEpicerie':
            dateEpicerie, // Ajoute la date de l'épicerie au niveau de la liste
        'dateCreation':
            DateTime.now(), // Ajoute une date de création pour la liste
      };

      // Met à jour Firestore avec la nouvelle liste ajoutée
      await docRef.update({
        'listesEpicerieComplete': FieldValue.arrayUnion([nouvelleListe]),
      });
    } catch (e) {
      throw Exception('Erreur lors de la sauvegarde des articles : $e');
    }
  }

  Future<void> saveListeEpicerieCompleteGroup(
    List<Map<String, dynamic>> articles,
  ) async {
    try {
      // Récupère l'ID de l'utilisateur connecté
      final userId = FirebaseAuth.instance.currentUser!.uid;

      // Ajoute la date de l'épicerie au niveau de la liste
      final DateTime dateEpicerie = DateTime.now();

      // Ajoute la date et l'heure actuelles à chaque article
      final articlesAvecDate =
          articles.map((article) {
            return {
              ...article,
              'Date/heure de l\'achat':
                  DateTime.now(), // Ajoute la date et l'heure pour chaque article
            };
          }).toList();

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
        throw Exception('Aucun groupe trouvé pour cet utilisateur.');
      }

      // Parcourt chaque groupe et ajoute les articles dans "listesEpicerieComplete"
      for (var groupDoc in groupesUtilisateur) {
        final groupData = groupDoc.data();

        // Ajoute une nouvelle liste avec les articles
        final Map<String, dynamic> nouvelleListe = {
          'articles': articlesAvecDate,
          'dateEpicerie':
              dateEpicerie, // Ajoute la date de l'épicerie au niveau de la liste
          'dateCreation':
              DateTime.now(), // Ajoute une date de création pour la liste
          'createdBy':
              FirebaseAuth.instance.currentUser!.displayName ??
              'Utilisateur inconnu',
          'createdById': userId,
        };

        // Met à jour Firestore avec la nouvelle liste ajoutée
        await FirebaseFirestore.instance
            .collection('groupes')
            .doc(groupDoc.id)
            .update({
              'listesEpicerieComplete': FieldValue.arrayUnion([nouvelleListe]),
            });
      }
    } catch (e) {
      throw Exception(
        'Erreur lors de la sauvegarde des articles dans les groupes : $e',
      );
    }
  }

  Future<List<Map<String, dynamic>>> fetchListesEpicerieComplete() async {
    try {
      // Récupère l'ID de l'utilisateur connecté
      final userId = FirebaseAuth.instance.currentUser!.uid;

      // Référence au document de l'utilisateur
      final docRef = FirebaseFirestore.instance.collection('users').doc(userId);

      // Récupère les données actuelles
      final docSnapshot = await docRef.get();
      if (!docSnapshot.exists) {
        throw Exception('Aucune liste trouvée pour cet utilisateur.');
      }

      // Récupère la liste actuelle des listes d'épicerie complète
      final List<dynamic> listesEpicerieComplete =
          docSnapshot.data()?['listesEpicerieComplete'] ?? [];

      // Initialise une liste pour stocker les listes formatées
      final List<Map<String, dynamic>> listesFormatees = [];

      // Parcourt chaque liste et formate les données
      int numeroListe = 1; // Commence la numérotation des listes à 1
      for (var liste in listesEpicerieComplete) {
        final List<dynamic> articles = liste['articles'] ?? [];
        final dateEpicerie =
            liste['dateEpicerie'] ??
            'Inconnue'; // Récupère la date de l'épicerie

        // Formate les articles
        final articlesFormates =
            articles.map((article) {
              return {
                'name': article['name'] ?? 'Article inconnu',
                'category': article['category'] ?? 'Catégorie inconnue',
                'quantity': article['quantity'] ?? 0,
                'statut': article['statut'] ?? 'Statut inconnu',
                'user_add_article': article['user_add_article'] ?? 'Inconnu',
                'dateAchat':
                    article['Date/heure de l\'achat'] ??
                    'Inconnue', // Date et heure de l'achat
              };
            }).toList();

        // Ajoute la liste formatée avec la date de l'épicerie
        listesFormatees.add({
          'nomListe': 'Liste $numeroListe', // Nom de la liste incrémental
          'dateEpicerie':
              dateEpicerie, // Ajoute la date de l'épicerie au niveau de la liste
          'articles': articlesFormates,
        });

        numeroListe++; // Incrémente le numéro de la liste
      }

      return listesFormatees;
    } catch (e) {
      throw Exception('Erreur lors de la récupération des listes : $e');
    }
  }
}
