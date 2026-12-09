import 'package:flutter/material.dart';

import '../theme/colores.dart';
import '../widgets/componentes.dart';

// ─────────────────────────────────────────────
// PARTIDOS Y PERFIL
// ─────────────────────────────────────────────

class PantallaSeccion extends StatelessWidget {
  final String icono;
  final String titulo;
  final String descripcion;

  const PantallaSeccion({
    super.key,
    required this.icono,
    required this.titulo,
    required this.descripcion,
  });

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: fondoTarjetaClaro,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(icono, style: const TextStyle(fontSize: 55)),
            ),
            const SizedBox(height: 28),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: texto.headlineLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              descripcion,
              textAlign: TextAlign.center,
              style: texto.bodyLarge?.copyWith(color: textoSecundario),
            ),
            const SizedBox(height: 28),
            const EtiquetaVerde('PRÓXIMAMENTE'),
          ],
        ),
      ),
    );
  }
}
