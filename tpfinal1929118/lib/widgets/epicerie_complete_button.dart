import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tpfinal1929118/services/epicerie_complete_service.dart';

class EpicerieCompleteButton extends StatelessWidget {
  final bool isButtonDisabled;
  final List<dynamic> articles;
  final String nomListe;
  final VoidCallback onComplete;

  const EpicerieCompleteButton({
    Key? key,
    required this.isButtonDisabled,
    required this.articles,
    required this.nomListe,
    required this.onComplete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final epicerieService = EpicerieCompleteService();

    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
      onPressed:
          isButtonDisabled
              ? null
              : () async {
                try {
                  // Filtre les articles avec le statut "acheté" ou "pas trouvé"
                  final List<Map<String, dynamic>> articlesValides =
                      articles
                          .where(
                            (article) =>
                                article['statut'] == 'acheté' ||
                                article['statut'] == 'pas trouvé',
                          )
                          .cast<Map<String, dynamic>>()
                          .toList();

                  if (articlesValides.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Aucun article valide à sauvegarder.'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    return;
                  }

                  // Sauvegarde les articles valides dans Firestore
                  await epicerieService.saveListeEpicerieCompleteUser(
                    FirebaseAuth.instance.currentUser!.uid,
                    articlesValides,
                  );

                  await epicerieService.saveListeEpicerieCompleteGroup(
                    articlesValides,
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Liste complétée et sauvegardée avec succès !',
                      ),
                      duration: Duration(seconds: 2),
                    ),
                  );

                  // Supprime les articles avec le statut "acheté" de la liste
                  articles.removeWhere(
                    (article) => article['statut'] == 'acheté',
                  );

                  // Appelle la fonction onComplete pour mettre à jour l'état
                  onComplete();
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Erreur lors de la sauvegarde : $e'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
      child: const Text(
        'Complété l\'achat',
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}
