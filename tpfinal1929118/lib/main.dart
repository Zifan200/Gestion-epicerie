import 'package:flutter/material.dart';
import 'package:tpfinal1929118/page/login.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: login());
  }
}
