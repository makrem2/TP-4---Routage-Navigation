import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class TabsScreen extends StatelessWidget {
  const TabsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Exemple avec onglets'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Accueil'),
              Tab(icon: Icon(Icons.shopping_cart), text: 'Produits'),
              Tab(icon: Icon(Icons.settings), text: 'Paramètres'),
            ],
          ),
        ),
        drawer: const AppDrawer(),
        body: const TabBarView(
          children: [
            Center(child: Text('Contenu Accueil')),
            Center(child: Text('Contenu Produits')),
            Center(child: Text('Contenu Paramètres')),
          ],
        ),
      ),
    );
  }
}
