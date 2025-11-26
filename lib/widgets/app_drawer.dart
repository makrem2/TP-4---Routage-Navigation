import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text('Menu de navigation',
                style: TextStyle(color: Colors.white, fontSize: 20)),
          ),
          ListTile(
            title: const Text('Accueil'),
            onTap: () => Navigator.pushNamed(context, '/'),
          ),
          ListTile(
            title: const Text('Produits'),
            onTap: () => Navigator.pushNamed(context, '/produits'),
          ),
          ListTile(
            title: const Text('Onglets'),
            onTap: () => Navigator.pushNamed(context, '/tabs'),
          ),
          ListTile(
            title: const Text('Faire un choix'),
            onTap: () => Navigator.pushNamed(context, '/choix'),
          ),
        ],
      ),
    );
  }
}
