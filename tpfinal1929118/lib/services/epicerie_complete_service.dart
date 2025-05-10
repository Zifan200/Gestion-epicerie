import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EpicerieCompleteService {
  /// Crée le champ `listesEpicerieComplete` dans Firestore s'il n'existe pas
  Future<void> _createListeEpicerieComplete(String userId) async {
    try {
      // Référence au document de l'utilisateur dans Firestore
      final docRef = FirebaseFirestore.instance.collection('users').doc(userId);
      final docSnapshot = await docRef.get();

      // Vérifie si le document existe
      if (!docSnapshot.exists) {
        // Si le document n'existe pas, initialise le champ `listesEpicerieComplete`
        await docRef.set({'listesEpicerieComplete': []});
      }
    } catch (e) {
      throw Exception(
        'Erreur lors de la création de la liste d\'épicerie complète : $e',
      );
    }
  }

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

  /// Sauvegarde les articles avec le statut "acheté" dans Firestore
  Future<void> saveListeEpicerieCompleteUser(
    String userId,
    List<Map<String, dynamic>> articles,
  ) async {
    try {
      // Ajoute la date et l'heure actuelles à chaque article
      final articlesAvecDate =
          articles.map((article) {
            return {...article, 'Date/heure de l\'achat': DateTime.now()};
          }).toList();

      // Crée le champ "listesEpicerieComplete" s'il n'existe pas
      await _createListeEpicerieComplete(userId);

      // Ajoute les articles à Firestore
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'listesEpicerieComplete': FieldValue.arrayUnion(articlesAvecDate),
      });
    } catch (e) {
      throw Exception('Erreur lors de la sauvegarde des articles : $e');
    }
  }
}
