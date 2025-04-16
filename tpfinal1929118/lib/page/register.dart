import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final _formKey = GlobalKey<FormState>();
  String? _name;
  String? _email;
  String? _password;
  String? _confirmPassword;

  void _submitAuthForm(String email, String password, String username) async {
    UserCredential authResult;

    try {
      // Création d'un nouvel utilisateur
      authResult = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Ajouter le nom d'utilisateur à Firebase
      await authResult.user?.updateDisplayName(username);

      // Afficher un message de succès
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Registration successful!')));

      // Rediriger vers la page d'accueil
      Navigator.pushNamed(context, '/home');
    } on FirebaseAuthException catch (e) {
      var message = "An error occurred. Please try again.";
      if (e.message != null) {
        message = e.message!;
      }

      // Afficher un message d'erreur
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } catch (err) {
      print("Unhandled error: $err");
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save(); // Sauvegarde les valeurs des champs

      if (_password != _confirmPassword) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
        return;
      }

      // Appeler la méthode pour soumettre les données à Firebase
      _submitAuthForm(_email!, _password!, _name!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center, // Centre le contenu
        padding: const EdgeInsets.all(16.0), // Ajoute un peu de marge
        color: Colors.blue,
        child: Card(
          elevation: 8, // Ajoute une ombre pour un effet visuel
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // Coins arrondis
          ),
          child: Padding(
            padding: const EdgeInsets.all(
              16.0,
            ), // Ajoute du padding à l'intérieur de la Card
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize:
                    MainAxisSize.min, // Adapte la taille de la Card au contenu
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.all(8.0),
                    child: const Text(
                      'Register Form',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16), // Espacement entre les widgets
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _name = value;
                    },
                  ),
                  const SizedBox(height: 16), // Espacement entre les champs
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _email = value;
                    },
                  ),
                  const SizedBox(height: 16), // Espacement entre les champs
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true, // Cache le texte pour le mot de passe
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _password = value;
                    },
                  ),
                  const SizedBox(height: 16), // Espacement entre les champs
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Confirm Password',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true, // Cache le texte pour le mot de passe
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _confirmPassword = value;
                    },
                  ),
                  const SizedBox(height: 16), // Espacement avant le bouton
                  ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.lightBlue, // Couleur de fond bleu clair
                      foregroundColor: Colors.white, // Couleur du texte blanc
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24.0,
                        vertical: 12.0,
                      ),
                    ),
                    child: const Text('Register'),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account?"),
                      TextButton(
                        onPressed: () {
                          // Naviguer vers la page de connexion
                          Navigator.pushNamed(context, '/login');
                        },
                        child: const Text('Login'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
