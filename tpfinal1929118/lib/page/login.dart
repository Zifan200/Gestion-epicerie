import 'package:flutter/material.dart';
import '../widgets/login_form.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OrientationBuilder(
        builder: (context, orientation) {
          return Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(16.0),
            color: Colors.blue,
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child:
                    orientation == Orientation.portrait
                        ? const LoginForm()
                        : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Expanded(
                              child: Center(
                                child: Text(
                                  'Bienvenue !',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(child: LoginForm()),
                          ],
                        ),
              ),
            ),
          );
        },
      ),
    );
  }
}
