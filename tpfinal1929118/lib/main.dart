import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tpfinal1929118/page/home.dart';
import 'package:tpfinal1929118/page/login.dart';
import 'package:tpfinal1929118/page/register.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Assure l'initialisation des widgets avant Firebase
  await Firebase.initializeApp(); // Initialise Firebase
  runApp(const MainApp());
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
      },
    );
  }
}
