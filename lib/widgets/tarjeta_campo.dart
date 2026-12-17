import 'package:flutter/material.dart';

import '../models/campo_futbol.dart';
import '../theme/colores.dart';
import 'componentes.dart';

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
      radio: 26,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: SizedBox(
          height: 190,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 1. Foto a ancho completo, alineada a la derecha.
              //    Así no hay borde recto de inicio de imagen.
              Image.asset(
                campo.imagen,
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
                errorBuilder: (_, __, ___) =>
                    const ColoredBox(color: fondoTarjeta),
              ),

              // 2. Degradado largo y progresivo: opaco a la izquierda,
              //    transparente hacia la derecha. Sin cortes.
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      fondoTarjeta,
                      fondoTarjeta.withValues(alpha: 0.99),
                      fondoTarjeta.withValues(alpha: 0.95),
                      fondoTarjeta.withValues(alpha: 0.88),
                      fondoTarjeta.withValues(alpha: 0.75),
                      fondoTarjeta.withValues(alpha: 0.55),
                      fondoTarjeta.withValues(alpha: 0.30),
                      fondoTarjeta.withValues(alpha: 0.10),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.18, 0.30, 0.42, 0.52, 0.62, 0.72, 0.84, 0.95],
                  ),
                ),
              ),

              // 3. Contenido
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
                            color: verdeOscuro.withValues(alpha: 0.9),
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
                                  fontWeight: FontWeight.w700,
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
                              color: acentoLima,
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