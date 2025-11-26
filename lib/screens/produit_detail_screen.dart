import 'package:flutter/material.dart';
import '../models/produit.dart';

class ProduitDetailScreen extends StatelessWidget {
  final Produit produit;

  const ProduitDetailScreen({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(produit.nom)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(produit.description,
            style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
