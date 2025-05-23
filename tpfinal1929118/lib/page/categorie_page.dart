import 'package:flutter/material.dart';
import 'package:tpfinal1929118/paysage/categorie_paysage.dart';
import 'package:tpfinal1929118/widgets/categorie.dart';

class CategoriePage extends StatelessWidget {
  const CategoriePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page des catégories'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          if (orientation == Orientation.landscape) {
            return const CategoriePaysage();
          } else {
            return const Categorie();
          }
        },
      ),
    );
  }
}
