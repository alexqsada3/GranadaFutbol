import 'package:flutter/material.dart';

import '../data/campos.dart';
import '../theme/colores.dart';
import '../widgets/componentes.dart';
import '../widgets/tarjeta_campo.dart';
import 'pantalla_detalle_campo.dart';

// ─────────────────────────────────────────────
// LISTA DE CAMPOS
// ─────────────────────────────────────────────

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

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 14),
          BotonVolver(
            texto: esSala ? 'Fútbol Sala' : 'Modalidades',
            onPressed: onVolver,
          ),
          const SizedBox(height: 14),
          TituloPantalla(
            subtitulo: 'Granada y alrededores',
            titulo: modalidad,
          ),
          const SizedBox(height: 8),
          Text(
            '${campos.length} instalaciones identificadas',
            style: const TextStyle(color: textoSecundario),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.only(bottom: 110),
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
          ),
        ],
      ),
    );
  }
}