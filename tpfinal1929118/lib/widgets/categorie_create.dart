import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';

class CategorieCreate extends StatefulWidget {
  const CategorieCreate({super.key});

  @override
  State<CategorieCreate> createState() => _CategorieCreateState();
}

class _CategorieCreateState extends State<CategorieCreate> {
  final TextEditingController _categorieController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Nom de la catégorie', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _categorieController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Entrez le nom de la catégorie',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer un nom de catégorie';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final categorie = _categorieController.text.trim();

                    try {
                      // Ajoute la catégorie via le Provider
                      Provider.of<MonProvider>(
                        context,
                        listen: false,
                      ).addCategorie(categorie);

                      // Réinitialise le champ et ferme le dialog
                      _categorieController.clear();
                      Navigator.of(context).pop();
                    } catch (e) {
                      // Affiche un message d'erreur si la catégorie existe déjà ou est invalide
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  }
                },
                child: const Text('Créer la catégorie'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
