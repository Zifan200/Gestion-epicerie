import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class GroupeCreate extends StatefulWidget {
  const GroupeCreate({super.key});

  @override
  State<GroupeCreate> createState() => _GroupeCreateState();
}

class _GroupeCreateState extends State<GroupeCreate> {
  final TextEditingController _groupNameController = TextEditingController();
  bool _isLoading = false;

  Future<void> _createGroup() async {
    final String groupName = _groupNameController.text.trim();
    final User? currentUser = FirebaseAuth.instance.currentUser;

    if (groupName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez entrer un nom pour le groupe.')),
      );
      return;
    }

    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vous devez être connecté pour créer un groupe.'),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Génère un ID unique pour le groupe
      final DocumentReference groupRef =
          FirebaseFirestore.instance.collection('groupes').doc();

      // Ajoute le groupe dans Firestore avec l'ID généré
      await groupRef.set({
        'id': groupRef.id, // Ajoute l'ID généré
        'name': groupName,
        'createdBy': currentUser.displayName ?? 'Utilisateur inconnu',
        'createdById': currentUser.uid,
        'createdAt': Timestamp.now(),
        'membres': [
          {
            'userId': currentUser.uid,
            'userName': currentUser.displayName ?? 'Utilisateur inconnu',
          },
        ], // Liste initiale des membres avec le créateur
      });

      // Met à jour la liste des groupes de l'utilisateur
      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .update({
            'groupIds': FieldValue.arrayUnion([groupRef.id]),
          });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Le groupe "$groupName" a été créé avec succès ! ID : ${groupRef.id}',
          ),
        ),
      );

      // Réinitialise le champ de texte
      _groupNameController.clear();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la création du groupe : $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créer un groupe'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Créer un nouveau groupe',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _groupNameController,
              decoration: const InputDecoration(
                labelText: 'Nom du groupe',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _createGroup,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12.0),
              ),
              child:
                  _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Créer le groupe'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _groupNameController.dispose();
    super.dispose();
  }
}
