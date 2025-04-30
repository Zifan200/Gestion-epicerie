import 'package:flutter/material.dart';
import 'package:tpfinal1929118/services/groupe_service.dart';

class GroupeAddUser extends StatefulWidget {
  const GroupeAddUser({super.key});

  @override
  State<GroupeAddUser> createState() => _GroupeAddUserState();
}

class _GroupeAddUserState extends State<GroupeAddUser> {
  final TextEditingController _emailController = TextEditingController();
  String? _selectedGroupId;
  List<Map<String, dynamic>> _userGroups = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchUserGroups();
  }

  Future<void> _fetchUserGroups() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final groups = await GroupeService.fetchUserGroups();
      setState(() {
        _userGroups = groups;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors du chargement des groupes : $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _addUserToGroup() async {
    final String email = _emailController.text.trim();

    if (email.isEmpty || _selectedGroupId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs.')),
      );
      return;
    }

    try {
      // Ajoute l'utilisateur au groupe et met à jour son document utilisateur
      await GroupeService.addUserToGroupAndUpdateUser(email, _selectedGroupId!);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Utilisateur ajouté au groupe avec succès.'),
        ),
      );

      // Réinitialise les champs
      _emailController.clear();
      setState(() {
        _selectedGroupId = null;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de l\'ajout de l\'utilisateur : $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un utilisateur'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Ajouter un utilisateur à un groupe',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Adresse e-mail de l\'utilisateur',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : DropdownButtonFormField<String>(
                  value: _selectedGroupId,
                  items:
                      _userGroups.map((group) {
                        return DropdownMenuItem<String>(
                          value: group['id'],
                          child: Text(group['name']),
                        );
                      }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedGroupId = value;
                    });
                  },
                  decoration: const InputDecoration(
                    labelText: 'Sélectionnez un groupe',
                    border: OutlineInputBorder(),
                  ),
                ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _addUserToGroup,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12.0),
              ),
              child: const Text('Ajouter au groupe'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
}
