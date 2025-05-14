import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:tpfinal1929118/page/article_page.dart';
import 'package:tpfinal1929118/page/cart_page.dart';
import 'package:tpfinal1929118/page/categorie_page.dart';
import 'package:tpfinal1929118/page/epicerie_complete.dart';
import 'package:tpfinal1929118/page/epicerie_complete_groupe_page.dart';
import 'package:tpfinal1929118/page/groupe_page.dart';
import 'package:tpfinal1929118/page/historique_page.dart';
import 'package:tpfinal1929118/page/home.dart';
import 'package:tpfinal1929118/page/login.dart';
import 'package:tpfinal1929118/page/register.dart';
import 'package:tpfinal1929118/providers/cart_provider.dart';
import 'package:tpfinal1929118/providers/mes_providers.dart';
import 'package:tpfinal1929118/widgets/groupe_add_user.dart';
import 'package:tpfinal1929118/widgets/groupe_create.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Assure l'initialisation des widgets avant Firebase
  await Firebase.initializeApp(); // Initialise Firebase
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MonProvider()..fetchCategories()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/home', // Page initiale
      routes: {
        '/login': (context) => const Login(), // Page de connexion
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const Home(), // Page d'accueil corrigée
        '/article_page': (context) => const ArticlePage(),
        '/categorie_page': (context) => const CategoriePage(),
        '/cart_page': (context) => const CartPage(), // Page du panier
        '/groupe_page': (context) => const GroupePage(),
        '/groupe_create': (context) => const GroupeCreate(),
        '/groupe_add_user': (context) => const GroupeAddUser(),
        '/historique_page': (context) => const HistoriquePage(),
        '/epicerie_complete': (context) => const EpicerieCompletePage(),
        '/epicerie_complete_groupe':
            (context) => const EpicerieCompleteGroupePage(),
      },
    );
  }
}
