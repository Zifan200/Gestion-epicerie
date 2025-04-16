import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;
    final String? displayName = user?.displayName;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          DropdownButton<String>(
            icon: const Icon(Icons.more_vert),
            items: const [
              DropdownMenuItem(
                value: "logout",
                child: Row(
                  children: [
                    Icon(Icons.exit_to_app, color: Colors.black),
                    SizedBox(width: 8),
                    Text("Logout"),
                  ],
                ),
              ),
            ],
            onChanged: (item) {
              if (item == "logout") {
                FirebaseAuth.instance.signOut();
                Navigator.pushNamed(
                  context,
                  '/login',
                ); // Redirige vers la page Login
              }
            },
          ),
        ],
      ),
      body: Center(
        child: Text(
          displayName != null ? 'Welcome, $displayName!' : 'Welcome!',
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
