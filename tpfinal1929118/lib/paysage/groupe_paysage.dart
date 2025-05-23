import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tpfinal1929118/page/groupe_epicerie.dart';

class GroupePaysage extends StatefulWidget {
  const GroupePaysage({super.key});

  @override
  State<GroupePaysage> createState() => _GroupeListState();
}

class _GroupeListState extends State<GroupePaysage> {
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

      final QuerySnapshot groupSnapshot =
          await FirebaseFirestore.instance
              .collection('groupes')
              .where(FieldPath.documentId, whereIn: groupIds)
              .get();

      setState(() {
        _groupes =
            groupSnapshot.docs
                .map((doc) => {'id': doc.id, 'name': doc['name']})
                .toList();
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
      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .update({
            'groupIds': FieldValue.arrayRemove([groupId]),
          });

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
    final bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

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
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GroupeEpicerie(groupId: groupe['id']),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child:
                  isLandscape
                      ? Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  groupe['name'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text('ID : ${groupe['id']}'),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.exit_to_app,
                              color: Colors.red,
                            ),
                            tooltip: 'Quitter le groupe',
                            onPressed: () => _leaveGroup(groupe['id']),
                          ),
                        ],
                      )
                      : ListTile(
                        title: Text(
                          groupe['name'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('ID du groupe : ${groupe['id']}'),
                        leading: const Icon(Icons.group, color: Colors.teal),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.exit_to_app,
                            color: Colors.red,
                          ),
                          tooltip: 'Quitter le groupe',
                          onPressed: () => _leaveGroup(groupe['id']),
                        ),
                      ),
            ),
          ),
        );
      },
    );
  }
}
