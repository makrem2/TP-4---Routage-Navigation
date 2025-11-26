import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/produits_screen.dart';
import 'screens/produit_detail_screen.dart';
import 'screens/choix_screen.dart';
import 'screens/tabs_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion Produits',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/produits': (context) => const ProduitsScreen(),
        '/tabs': (context) => const TabsScreen(),
        '/choix': (context) => const ChoixScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/produitDetail') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) =>
                ProduitDetailScreen(produit: args['produit']),
          );
        }
        return null;
      },
    );
  }
}
