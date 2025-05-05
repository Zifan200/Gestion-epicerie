import 'package:flutter/material.dart';
import 'package:tpfinal1929118/widgets/groupe_fetch_epicerie.dart';

class GroupeEpicerie extends StatelessWidget {
  final String groupId; // Ajoutez un champ pour le groupId

  const GroupeEpicerie({
    super.key,
    required this.groupId,
  }); // Ajoutez un paramètre requis

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Groupe Epicerie'),
        backgroundColor: Colors.blue, // Couleur de la barre d'application
      ),
      body: GroupeFetchEpicerie(groupId: groupId), // Passez le groupId ici
    );
  }
}
