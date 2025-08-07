import 'package:flutter/material.dart';

class PrincipalPage extends StatelessWidget {
  const PrincipalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Página Principal'),
        backgroundColor: Colors.green[700],
      ),
      body: const Center(
        child: Text(
          'Bem-vindo à Página Principal!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
