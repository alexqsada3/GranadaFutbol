import 'package:flutter/material.dart';

import '../theme/colores.dart';
import 'componentes.dart';

// ─────────────────────────────────────────────
// TARJETA DE MODALIDAD
// ─────────────────────────────────────────────

class TarjetaModalidad extends StatelessWidget {
  final String icono;
  final String titulo;
  final String descripcion;
  final VoidCallback? onTap;

  const TarjetaModalidad({
    super.key,
    required this.icono,
    required this.titulo,
    required this.descripcion,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;

    return TarjetaBase(
      onTap: onTap,
      child: SizedBox.expand(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 55,
                height: 55,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: verdeOscuro,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  icono,
                  style: const TextStyle(
                    color: verdePrincipal,
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titulo,
                      style: texto.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      descripcion,
                      style:
                          texto.bodyMedium?.copyWith(color: textoSecundario),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward, color: verdePrincipal),
            ],
          ),
        ),
      ),
    );
  }
}
