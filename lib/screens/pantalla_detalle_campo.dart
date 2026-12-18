import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/campo_futbol.dart';
import '../theme/colores.dart';
import '../widgets/componentes.dart';

class PantallaDetalleCampo extends StatelessWidget {
  final CampoFutbol campo;

  const PantallaDetalleCampo({super.key, required this.campo});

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
    final punto = LatLng(campo.lat, campo.lng);

    return Scaffold(
      backgroundColor: fondoOscuro,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: fondoOscuro,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    campo.imagen,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF214B32), fondoTarjeta],
                        ),
                      ),
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.2),
                          fondoOscuro.withValues(alpha: 0.95),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  campo.nombre,
                  style: GoogleFonts.barlowCondensed(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  campo.ubicacion,
                  style: const TextStyle(color: textoSecundario, fontSize: 14),
                ),
                const SizedBox(height: 16),
                EtiquetaVerde(_etiqueta),
                const SizedBox(height: 18),
                Text(
                  campo.descripcion,
                  style: const TextStyle(color: Colors.white70, fontSize: 15),
                ),
                const SizedBox(height: 24),
                ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: SizedBox(
                    height: 200,
                    child: FlutterMap(
                      options: MapOptions(
                        initialCenter: punto,
                        initialZoom: 15,
                        interactionOptions: const InteractionOptions(
                          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                        ),
                      ),
                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.granadafutbol.app',
                        ),
                        MarkerLayer(
                          markers: [
                            Marker(
                              point: punto,
                              width: 44,
                              height: 44,
                              child: const Icon(
                                Icons.location_on,
                                color: verdePrincipal,
                                size: 40,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 54,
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
              ]),
            ),
          ),
        ],
      ),
    );
  }
}