import 'package:flutter/material.dart';

import '../theme/colores.dart';

// ─────────────────────────────────────────────
// COMPONENTES DE DISEÑO
// ─────────────────────────────────────────────

class EtiquetaVerde extends StatelessWidget {
  final String texto;

  const EtiquetaVerde(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: verdePrincipal.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Text(
        texto,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: verdePrincipal,
              fontWeight: FontWeight.w600,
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
            color: verdePrincipal,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          titulo,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
        ),
      ],
    );
  }
}

/// Botón "volver" verde usado en las sub-pantallas de Campos.
class BotonVolver extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;

  const BotonVolver({super.key, required this.texto, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.arrow_back, color: verdePrincipal),
      label: Text(texto, style: const TextStyle(color: verdePrincipal)),
    );
  }
}

/// Tarjeta oscura con borde y esquinas redondeadas, opcionalmente pulsable.
class TarjetaBase extends StatelessWidget {
  final Widget child;
  final double radio;
  final VoidCallback? onTap;
  final Gradient? gradiente;

  const TarjetaBase({
    super.key,
    required this.child,
    this.radio = 22,
    this.onTap,
    this.gradiente,
  });

  @override
  Widget build(BuildContext context) {
    final borde = BorderRadius.circular(radio);
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          color: gradiente == null ? fondoTarjeta : null,
          gradient: gradiente,
          borderRadius: borde,
          border: Border.all(color: bordeTarjeta),
        ),
        child: InkWell(
          borderRadius: borde,
          onTap: onTap,
          child: child,
        ),
      ),
    );
  }
}
