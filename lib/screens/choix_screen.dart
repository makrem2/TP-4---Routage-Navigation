import 'package:flutter/material.dart';

class ChoixScreen extends StatelessWidget {
  const ChoixScreen({super.key});

  Future<void> _faireChoix(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SelectionScreen()),
    );

    if (result != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Vous avez choisi : $result')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Faire un choix')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _faireChoix(context),
          child: const Text('Ouvrir l’écran de choix'),
        ),
      ),
    );
  }
}

class SelectionScreen extends StatelessWidget {
  const SelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sélectionnez une option')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context, 'Oui'),
              child: const Text('Oui'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, 'Non'),
              child: const Text('Non'),
            ),
          ],
        ),
      ),
    );
  }
}
