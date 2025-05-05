import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tpfinal1929118/page/groupe_epicerie.dart';
import 'package:tpfinal1929118/widgets/groupe_fetch_epicerie.dart';

class GroupeList extends StatefulWidget {
  const GroupeList({super.key});

  @override
  State<GroupeList> createState() => _GroupeListState();
}

class _GroupeListState extends State<GroupeList> {
  List<Map<String, dynamic>> _groupes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchUserGroups();
  }

  Future<void> _fetchUserGroups() async {
    try {
      final User? currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Vous devez être connecté.')),
        );
        return;
      }

      // Récupère les IDs des groupes de l'utilisateur
      final DocumentSnapshot userDoc =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(currentUser.uid)
              .get();

      final List<dynamic> groupIds = userDoc['groupIds'] ?? [];

      if (groupIds.isEmpty) {
        setState(() {
          _groupes = [];
          _isLoading = false;
        });
        return;
      }

      // Récupère les informations des groupes à partir de leurs IDs
      final QuerySnapshot groupSnapshot =
          await FirebaseFirestore.instance
              .collection('groupes')
              .where(FieldPath.documentId, whereIn: groupIds)
              .get();

      setState(() {
        _groupes =
            groupSnapshot.docs.map((doc) {
              return {'id': doc.id, 'name': doc['name']};
            }).toList();
        _isLoading = false;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors du chargement des groupes : $e')),
      );
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _leaveGroup(String groupId) async {
    final User? currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vous devez être connecté.')),
      );
      return;
    }

    try {
      // Supprime l'ID du groupe de la liste `groupIds` de l'utilisateur
      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .update({
            'groupIds': FieldValue.arrayRemove([groupId]),
          });

      // Supprime l'utilisateur de la liste des membres du groupe
      await FirebaseFirestore.instance
          .collection('groupes')
          .doc(groupId)
          .update({
            'membres': FieldValue.arrayRemove([
              {
                'userId': currentUser.uid,
                'userName': currentUser.displayName ?? 'Utilisateur inconnu',
              },
            ]),
          });

      // Met à jour l'interface utilisateur
      setState(() {
        _groupes.removeWhere((groupe) => groupe['id'] == groupId);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vous avez quitté le groupe.')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la sortie du groupe : $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_groupes.isEmpty) {
      return const Center(
        child: Text(
          'Vous ne faites partie d\'aucun groupe.',
          style: TextStyle(fontSize: 16, color: Colors.teal),
        ),
      );
    }

    return ListView.builder(
      itemCount: _groupes.length,
      itemBuilder: (context, index) {
        final groupe = _groupes[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          child: InkWell(
            onTap: () {
              // Navigue vers la page GroupeEpicerie
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GroupeEpicerie(groupId: groupe['id']),
                ),
              );
            },
            child: ListTile(
              title: Text(
                groupe['name'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('ID du groupe : ${groupe['id']}'),
              leading: const Icon(Icons.group, color: Colors.teal),
              trailing: IconButton(
                icon: const Icon(Icons.exit_to_app, color: Colors.red),
                tooltip: 'Quitter le groupe',
                onPressed: () => _leaveGroup(groupe['id']),
              ),
            ),
          ),
        );
      },
    );
  }
}
