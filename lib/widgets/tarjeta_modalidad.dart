import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/colores.dart';
import 'componentes.dart';

// ─────────────────────────────────────────────
// TARJETA DE MODALIDAD (ESTILO iOS)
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
      radio: 26,
      child: SizedBox.expand(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: verdeOscuro,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  icono,
                  style: GoogleFonts.barlowCondensed(
                    color: verdePrincipal,
                    fontWeight: FontWeight.w900,
                    fontSize: 24,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titulo,
                      style: texto.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      descripcion,
                      style: texto.bodyMedium?.copyWith(
                        color: textoSecundario,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: verdePrincipal.withValues(alpha: 0.9),
                size: 26,
              ),
            ],
          ),
        ),
      ),
    );
  }
}