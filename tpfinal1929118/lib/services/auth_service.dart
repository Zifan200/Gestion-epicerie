import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  // Fonction pour inscrire un utilisateur et l'ajouter à Firestore
  static Future<void> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      // Inscription de l'utilisateur avec Firebase Authentication
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      // Ajoute le nom d'utilisateur à Firebase Authentication
      await userCredential.user?.updateDisplayName(name);

      // Ajoute l'utilisateur dans la collection Firestore "users"
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userCredential.user!.uid)
          .set({
            'name': name,
            'email': email,
            'groupIds': [], // Initialise une liste vide pour les groupes
            'createdAt': Timestamp.now(),
          });
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        throw Exception("This email is already in use.");
      } else if (e.code == 'weak-password') {
        throw Exception("The password is too weak.");
      } else {
        throw Exception("An error occurred. Please try again.");
      }
    } catch (e) {
      throw Exception("Unhandled error: $e");
    }
  }
}
