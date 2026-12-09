import 'package:flutter/material.dart';

import 'screens/app_principal.dart';
import 'theme/colores.dart';

// ─────────────────────────────────────────────
// PUNTO DE ENTRADA (equivale a MainActivity)
// ─────────────────────────────────────────────

void main() {
  runApp(const GranadaFutbol());
}

class GranadaFutbol extends StatelessWidget {
  const GranadaFutbol({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GranadaFútbol',
      debugShowCheckedModeBanner: false,
      theme: temaGranadaFutbol(),
      home: const GranadaFutbolApp(),
    );
  }
}
