import 'dart:ui';
import 'package:flutter/material.dart';

import '../data/campos.dart';
import '../theme/colores.dart';
import '../widgets/componentes.dart';
import '../widgets/tarjeta_campo.dart';
import 'pantalla_detalle_campo.dart';

class PantallaListaCampos extends StatelessWidget {
  final String modalidad;
  final VoidCallback onVolver;

  const PantallaListaCampos({
    super.key,
    required this.modalidad,
    required this.onVolver,
  });

  @override
  Widget build(BuildContext context) {
    final campos = obtenerCampos(modalidad);
    final esSala = modalidad == 'Pista' || modalidad == 'Pabellón';

    return Stack(
      children: [
        // ─────────────────────────────────────────────
        // 1. Lista de tarjetas ocupando toda la pantalla
        //    (pasa por detrás de la cabecera)
        // ─────────────────────────────────────────────
        ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 190, 20, 110),
          itemCount: campos.length,
          separatorBuilder: (context, index) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final campo = campos[index];
            return TarjetaCampo(
              campo: campo,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PantallaDetalleCampo(campo: campo),
                ),
              ),
            );
          },
        ),

        // ─────────────────────────────────────────────
        // 2. Cabecera translúcida con blur (tipo iOS)
        // ─────────────────────────────────────────────
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      fondoOscuro.withValues(alpha: 0.85),
                      fondoOscuro.withValues(alpha: 0.65),
                      fondoOscuro.withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.65, 1.0],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BotonVolver(
                      texto: esSala ? 'Fútbol Sala' : 'Modalidades',
                      onPressed: onVolver,
                    ),
                    const SizedBox(height: 10),
                    TituloPantalla(
                      subtitulo: 'Granada y alrededores',
                      titulo: modalidad,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${campos.length} instalaciones identificadas',
                      style: const TextStyle(color: textoSecundario),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}