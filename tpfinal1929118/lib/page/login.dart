import 'package:flutter/material.dart';
import '../widgets/login_form.dart'; // Import du formulaire

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(16.0),
        color: Colors.blue,
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Padding(
            padding: EdgeInsets.all(16.0),
            child: LoginForm(), // Utilisation du formulaire séparé
          ),
        ),
      ),
    );
  }
}
