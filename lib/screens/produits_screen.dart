import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../widgets/app_drawer.dart';

class ProduitsScreen extends StatelessWidget {
  const ProduitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final produits = List.generate(
      10,
      (i) => Produit('Produit $i', 'Description du produit $i'),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Liste des produits')),
      drawer: const AppDrawer(),
      body: ListView.builder(
        itemCount: produits.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(produits[index].nom),
            subtitle: Text(produits[index].description),
            onTap: () {
              Navigator.pushNamed(
                context,
                '/produitDetail',
                arguments: {'produit': produits[index]},
              );
            },
          );
        },
      ),
    );
  }
}
