import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class TelaRelatorio extends StatelessWidget {
  final String nomePlanta;
  final double nivelAgua;
  final String situacao;

  const TelaRelatorio({
    super.key,
    required this.nomePlanta,
    required this.nivelAgua,
    required this.situacao,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Relatório da Horta'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Nome da planta: $nomePlanta',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 12),
            Text(
              'Nível de água: $nivelAgua%',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 12),
            Text(
              'Situação: $situacao',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Voltar'),
            ),
          ],
        ),
      ),
    );
  }
}