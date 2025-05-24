import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/providers/cart_provider.dart';
import 'package:tpfinal1929118/services/cart_service.dart';

class CartShow extends StatelessWidget {
  const CartShow({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    return Scaffold(
      body:
          cartProvider.cartItems.isEmpty
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.shopping_cart_outlined, // Icône de panier vide
                      size: 80, // Taille de l'icône
                      color: Colors.grey, // Couleur de l'icône
                    ),
                    const SizedBox(
                      height: 16,
                    ), // Espacement entre l'icône et le texte
                    const Text(
                      'Votre panier est vide.',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54, // Couleur du texte
                      ),
                    ),
                    const SizedBox(
                      height: 24,
                    ), // Espacement entre le texte et le bouton
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.teal, // Couleur de fond du bouton
                        foregroundColor: Colors.white, // Couleur du texte
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24.0,
                          vertical: 12.0,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/home');
                      },
                      child: const Text(
                        'Retour à l\'accueil',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              )
              : Container(
                child: ReorderableListView(
                  onReorder: (oldIndex, newIndex) {
                    // Ajuste l'index si l'élément est déplacé vers le bas
                    if (newIndex > oldIndex) {
                      newIndex -= 1;
                    }
                    cartProvider.reorderCartItems(oldIndex, newIndex);
                  },
                  children: [
                    for (
                      int index = 0;
                      index < cartProvider.cartItems.length;
                      index++
                    )
                      Card(
                        key: ValueKey(
                          cartProvider.cartItems[index],
                        ), // Clé unique pour chaque élément
                        margin: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 16.0,
                        ),
                        child: ListTile(
                          title: Text(cartProvider.cartItems[index]['name']),
                          subtitle: Text(
                            'Catégorie: ${cartProvider.cartItems[index]['category']} | Quantité: ${cartProvider.cartItems[index]['quantity']}',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              final removedName =
                                  cartProvider
                                      .cartItems[index]['name']; // <-- Stocke le nom AVANT suppression
                              cartProvider.removeFromCart(
                                cartProvider.cartItems[index],
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '$removedName a été supprimé du panier.',
                                  ),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          key: const Key('createListButton'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue, // Couleur de fond du bouton
            foregroundColor: Colors.white, // Couleur du texte
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 12.0,
            ),
          ),
          onPressed: () async {
            print("pressed");
            try {
              await CartService().addArticlesToListeEpicerieGroupe(
                cartProvider.cartItems,
              );
              await CartService().addArticlesToListeEpicerieUser(
                cartProvider.cartItems,
              );
              cartProvider.clearCart(); // Vide le panier après la commande
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Erreur lors de l\'ajout des articles : $e'),
                  duration: const Duration(seconds: 2),
                ),
              );
            }
            // Action à effectuer lors de la confirmation de la commande
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Liste créé!'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          child: const Text(
            'Créer la liste d\'épicerie',
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
