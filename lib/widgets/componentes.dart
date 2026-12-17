import 'dart:ui';
import 'package:flutter/material.dart';

import '../theme/colores.dart';

// ─────────────────────────────────────────────
// COMPONENTES DE DISEÑO (GLASS iOS + ACENTO NEÓN)
// ─────────────────────────────────────────────

class EtiquetaVerde extends StatelessWidget {
  final String texto;

  const EtiquetaVerde(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: acentoLima.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: acentoLima.withValues(alpha: 0.35),
          width: 0.8,
        ),
      ),
      child: Text(
        texto,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: acentoLima,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
            ),
      ),
    );
  }
}

class TituloPantalla extends StatelessWidget {
  final String subtitulo;
  final String titulo;

  const TituloPantalla({
    super.key,
    required this.subtitulo,
    required this.titulo,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          subtitulo.toUpperCase(),
          style: const TextStyle(
            color: acentoLima, // detalle neón
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          titulo,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -0.8,
              ),
        ),
      ],
    );
  }
}

/// Botón "volver" estilo iOS: píldora de cristal con chevron.
class BotonVolver extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;

  const BotonVolver({super.key, required this.texto, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.16),
                width: 0.8,
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(50),
              onTap: onPressed,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.chevron_left,
                        color: acentoLima, size: 20),
                    const SizedBox(width: 2),
                    Text(
                      texto,
                      style: const TextStyle(
                        color: acentoLima,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Tarjeta de cristal tipo iOS: translúcida, desenfocada y con borde luminoso.
class TarjetaBase extends StatelessWidget {
  final Widget child;
  final double radio;
  final VoidCallback? onTap;
  final Gradient? gradiente;

  const TarjetaBase({
    super.key,
    required this.child,
    this.radio = 26,
    this.onTap,
    this.gradiente,
  });

  @override
  Widget build(BuildContext context) {
    final borde = BorderRadius.circular(radio);
    return Container(
      decoration: BoxDecoration(
        borderRadius: borde,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borde,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            decoration: BoxDecoration(
              color: gradiente == null
                  ? fondoTarjeta.withValues(alpha: 0.55)
                  : null,
              gradient: gradiente,
              borderRadius: borde,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.14),
                width: 0.8,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: borde,
                onTap: onTap,
                splashColor: acentoLima.withValues(alpha: 0.10),
                highlightColor: acentoLima.withValues(alpha: 0.05),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}