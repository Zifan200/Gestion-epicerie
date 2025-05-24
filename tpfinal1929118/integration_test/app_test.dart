import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tpfinal1929118/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Flux complet : login, création et sauvegarde liste', (
    WidgetTester tester,
  ) async {
    // Initialise Firebase
    await Firebase.initializeApp();

    // Déconnecte l'utilisateur avant de lancer l'app
    await FirebaseAuth.instance.signOut();

    app.main();
    await tester.pumpAndSettle();

    // 1. Clique sur le bouton "Login" pour accéder au formulaire de connexion
    await tester.tap(find.byKey(const Key('goLogin')));
    await tester.pumpAndSettle();

    // 2. Connexion utilisateur
    await tester.enterText(
      find.byKey(const Key('emailField')),
      'test@acme.com',
    );

    await tester.enterText(find.byKey(const Key('passwordField')), '20254321');
    await tester.pumpAndSettle();

    await tester.pump(const Duration(seconds: 2));

    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    // 3. ajouter des articles à la liste d'épicerie
    await tester.tap(find.byKey(const Key('addArticleButton_0')));
    await tester.pumpAndSettle();

    // 3. naviguer vers la page du panier
    await tester.tap(find.byKey(const Key('goCart')));
    await tester.pumpAndSettle();

    // 4. Créer une liste d'épicerie
    await tester.tap(find.byKey(const Key('createListButton')));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));

    // 5. Diriger vers la page pour completer une liste d'épicerie
    await tester.tap(find.byKey(const Key('epicerie_complete_button')));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));

    // 6. Completer la liste d'épicerie
    await tester.tap(find.byKey(const Key('historique_list')).last);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('choixBouton')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('completerButton')));
    await tester.pumpAndSettle();
  });
}
