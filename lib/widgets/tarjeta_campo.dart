import 'package:flutter/material.dart';

import '../models/campo_futbol.dart';
import '../theme/colores.dart';
import 'componentes.dart';

// ─────────────────────────────────────────────
// TARJETA DE CADA INSTALACIÓN
// ─────────────────────────────────────────────

class TarjetaCampo extends StatelessWidget {
  final CampoFutbol campo;
  final VoidCallback onTap;

  const TarjetaCampo({
    super.key,
    required this.campo,
    required this.onTap,
  });

  String get _etiqueta {
    if (campo.pendienteVerificacion) return 'PENDIENTE DE VERIFICAR';
    if (campo.reservaDirecta) return 'PLATAFORMA DE RESERVAS';
    return 'CONSULTAR ALQUILER';
  }

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;

    return TarjetaBase(
      onTap: onTap,
      radio: 24,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          height: 185,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: fondoTarjeta),

              Align(
                alignment: Alignment.centerRight,
                child: FractionallySizedBox(
                  widthFactor: 0.65,
                  heightFactor: 1,
                  child: Image.asset(
                    campo.imagen,
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ),
              ),

              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      fondoTarjeta,
                      fondoTarjeta.withValues(alpha: 0.85),
                      fondoTarjeta.withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.45, 0.85],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: verdeOscuro,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.place,
                            color: verdePrincipal,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                campo.nombre,
                                style: texto.titleMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                campo.ubicacion,
                                style: texto.bodySmall
                                    ?.copyWith(color: textoSecundario),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          campo.descripcion,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            EtiquetaVerde(_etiqueta),
                            const Spacer(),
                            const Icon(
                              Icons.arrow_forward_ios,
                              color: verdePrincipal,
                              size: 16,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}