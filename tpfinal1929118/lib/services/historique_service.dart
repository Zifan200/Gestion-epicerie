import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HistoriqueService {
  Future<List<dynamic>> fetchHistoriqueEpicerie() async {
    final user = await FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception('Utilisateur non connecté.');
    }

    final userId = user.uid;

    // Récupère le document de l'utilisateur
    final docSnapshot =
        await FirebaseFirestore.instance.collection('users').doc(userId).get();

    if (!docSnapshot.exists) {
      throw Exception('Aucune liste d\'épicerie trouvée pour cet utilisateur.');
    }

    // Récupère les listes d'épicerie
    final data = docSnapshot.data();
    final listesEpicerie = data?['listesEpicerie'] ?? [];

    return listesEpicerie;
  }
}
