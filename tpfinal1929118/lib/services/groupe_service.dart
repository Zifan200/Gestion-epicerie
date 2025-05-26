import 'package:cloud_firestore/cloud_firestore.dart';

class GroupeService {
  // Récupère les groupes où l'utilisateur connecté est membre
  static Future<List<Map<String, dynamic>>> fetchUserGroups() async {
    final QuerySnapshot snapshot =
        await FirebaseFirestore.instance.collection('groupes').get();

    return snapshot.docs.map((doc) {
      return {'id': doc.id, 'name': doc['name']};
    }).toList();
  }

  // Ajoute un utilisateur au groupe et met à jour sa liste de groupes
  static Future<void> addUserToGroupAndUpdateUser(
    String email,
    String groupId,
  ) async {
    // Recherche l'utilisateur dans Firestore
    final QuerySnapshot userSnapshot =
        await FirebaseFirestore.instance
            .collection('users')
            .where('email', isEqualTo: email)
            .get();

    if (userSnapshot.docs.isEmpty) {
      throw Exception('Utilisateur introuvable.');
    }

    final userDoc = userSnapshot.docs.first;
    final String userId = userDoc.id;
    final String userName = userDoc['name'];

    // Ajoute l'utilisateur au groupe (dans 'membres' et 'membresIds')
    await FirebaseFirestore.instance.collection('groupes').doc(groupId).update({
      'membres': FieldValue.arrayUnion([
        {'userId': userId, 'userName': userName},
      ]),
      'membresIds': FieldValue.arrayUnion([userId]),
    });

    // Met à jour la liste des groupes de l'utilisateur
    await FirebaseFirestore.instance.collection('users').doc(userId).update({
      'groupIds': FieldValue.arrayUnion([groupId]),
    });
  }

  Future<List<dynamic>> fetchListeEpicerieGroupe(String groupId) async {
    // Récupère les informations du groupe
    final docSnapshot =
        await FirebaseFirestore.instance
            .collection('groupes')
            .doc(groupId)
            .get();

    if (!docSnapshot.exists) {
      throw Exception('Aucune liste d\'épicerie trouvée pour ce groupe.');
    }

    // Récupère les listes d'épicerie
    final data = docSnapshot.data();
    final listesEpicerie = data?['listesEpicerie'] ?? [];

    return listesEpicerie;
  }
}
