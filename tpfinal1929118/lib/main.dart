import 'package:flutter/material.dart';
import 'package:tpfinal1929118/page/login.dart';
import 'package:tpfinal1929118/page/register.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/login', // Page initiale
      routes: {
        '/login': (context) => const login(),
        '/register':
            (context) => const RegisterPage(), // Route pour RegisterPage
      },
    );
  }
}
