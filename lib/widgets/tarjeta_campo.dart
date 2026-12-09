import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/campo_futbol.dart';
import '../theme/colores.dart';
import 'componentes.dart';

// ─────────────────────────────────────────────
// TARJETA DE CADA INSTALACIÓN
// ─────────────────────────────────────────────

class TarjetaCampo extends StatelessWidget {
  final CampoFutbol campo;

  const TarjetaCampo({super.key, required this.campo});

  Future<void> _abrirEnlace(BuildContext context) async {
    final abierto = await launchUrl(
      Uri.parse(campo.enlace),
      mode: LaunchMode.externalApplication,
    );
    if (!abierto && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir el enlace')),
      );
    }
  }

  String get _etiqueta {
    if (campo.pendienteVerificacion) return 'PENDIENTE DE VERIFICAR';
    if (campo.reservaDirecta) return 'PLATAFORMA DE RESERVAS';
    return 'CONSULTAR ALQUILER';
  }

  String get _textoBoton {
    if (campo.pendienteVerificacion) return 'Consultar instalación';
    if (campo.reservaDirecta) return 'Consultar disponibilidad y reservar';
    return 'Consultar alquiler';
  }

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;

    return TarjetaBase(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: verdeOscuro,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.place, color: verdePrincipal),
                ),
                const SizedBox(width: 12),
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
                      ),
                      const SizedBox(height: 4),
                      Text(
                        campo.ubicacion,
                        style:
                            texto.bodySmall?.copyWith(color: textoSecundario),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              campo.descripcion,
              style: const TextStyle(color: textoSecundario),
            ),
            const SizedBox(height: 14),
            EtiquetaVerde(_etiqueta),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                onPressed: () => _abrirEnlace(context),
                style: FilledButton.styleFrom(
                  backgroundColor: verdePrincipal,
                  foregroundColor: fondoOscuro,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        _textoBoton,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
