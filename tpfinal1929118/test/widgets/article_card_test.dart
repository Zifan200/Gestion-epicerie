import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/widgets/article_card.dart';
import 'package:tpfinal1929118/providers/cart_provider.dart';

void main() {
  testWidgets('Appuyer sur "Ajouter" ajoute au panier et affiche un SnackBar', (
    WidgetTester tester,
  ) async {
    // Crée une instance de CartProvider
    final cartProvider = CartProvider();

    // Simule un article à ajouter au panier
    final article = {
      'name': 'Chocolat',
      'category': 'Confiserie',
      'quantity': 1,
      'user_add_article': 'Alice',
    };

    // Crée un widget ArticleCard avec le provider
    await tester.pumpWidget(
      ChangeNotifierProvider<CartProvider>.value(
        value: cartProvider,
        child: MaterialApp(
          home: Scaffold(body: ArticleCard(article: article, index: 0)),
        ),
      ),
    );

    // Vérifie que le bouton "Ajouter" est présent
    expect(find.text('Ajouter'), findsOneWidget);

    // Appuie sur le bouton "Ajouter"
    await tester.tap(find.text('Ajouter'));
    await tester.pump(); // Laisse le temps au SnackBar d'apparaître

    // Vérifie que le SnackBar s'affiche avec le bon texte
    expect(
      find.textContaining('1x Chocolat ajouté(s) au panier.'),
      findsOneWidget,
    );

    // Vérifie que CartProvider.addToCart a bien ajouté l'article
    expect(cartProvider.cartItems.length, 1);
    expect(cartProvider.cartItems[0]['name'], 'Chocolat');
    expect(cartProvider.cartItems[0]['category'], 'Confiserie');
    expect(cartProvider.cartItems[0]['quantity'], 1);
    expect(cartProvider.cartItems[0]['user_add_article'], 'Alice');
  });
  // Pourquoi j'ai choisi ce test :
  // - Vérifie que le bouton "Ajouter" est bien affiché dans le widget.
  // - Vérifie que l'action sur le bouton ajoute l'article au panier via CartProvider.
  // - Vérifie que le SnackBar s'affiche avec le bon message après l'ajout.
  // - Garantit que l'intégration entre le widget, le provider et l'UI fonctionne correctement.
  // - Le test est isolé, rapide et ne dépend d'aucun service externe.
}
