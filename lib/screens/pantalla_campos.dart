import 'package:flutter/material.dart';

import '../theme/colores.dart';
import '../widgets/componentes.dart';
import '../widgets/tarjeta_modalidad.dart';
import 'pantalla_lista_campos.dart';

// ─────────────────────────────────────────────
// MENÚ PRINCIPAL DE CAMPOS
// ─────────────────────────────────────────────

class PantallaCampos extends StatefulWidget {
  const PantallaCampos({super.key});

  @override
  State<PantallaCampos> createState() => _PantallaCamposState();
}

class _PantallaCamposState extends State<PantallaCampos> {
  String? _modalidadSeleccionada;

  void _seleccionar(String? modalidad) =>
      setState(() => _modalidadSeleccionada = modalidad);

  bool _esFutbolSala(String m) => m == 'Pista' || m == 'Pabellón';

  @override
  Widget build(BuildContext context) {
    final modalidad = _modalidadSeleccionada;

    if (modalidad != null) {
      // Botón "atrás" de Android vuelve un nivel en vez de cerrar la app
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          _seleccionar(_esFutbolSala(modalidad) ? 'Fútbol Sala' : null);
        },
        child: modalidad == 'Fútbol Sala'
            ? PantallaTiposFutbolSala(
                onElegirTipo: _seleccionar,
                onVolver: () => _seleccionar(null),
              )
            : PantallaListaCampos(
                modalidad: modalidad,
                onVolver: () => _seleccionar(
                  _esFutbolSala(modalidad) ? 'Fútbol Sala' : null,
                ),
              ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const TituloPantalla(
            subtitulo: 'Explorar instalaciones',
            titulo: 'Campos',
          ),
          const SizedBox(height: 8),
          Text(
            '¿A qué quieres jugar hoy?',
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: textoSecundario),
          ),
          const SizedBox(height: 22),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: TarjetaModalidad(
                    icono: '01',
                    titulo: 'Fútbol Sala',
                    descripcion: 'Pistas y pabellones',
                    onTap: () => _seleccionar('Fútbol Sala'),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: TarjetaModalidad(
                    icono: '02',
                    titulo: 'Fútbol Volta',
                    descripcion: 'Fútbol 5 · Césped artificial',
                    onTap: () => _seleccionar('Fútbol Volta'),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: TarjetaModalidad(
                    icono: '03',
                    titulo: 'Fútbol 7',
                    descripcion: 'Campos de fútbol 7',
                    onTap: () => _seleccionar('Fútbol 7'),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: TarjetaModalidad(
                    icono: '04',
                    titulo: 'Fútbol 11',
                    descripcion: 'Campos de fútbol 11',
                    onTap: () => _seleccionar('Fútbol 11'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SUBMENÚ FÚTBOL SALA
// ─────────────────────────────────────────────

class PantallaTiposFutbolSala extends StatelessWidget {
  final ValueChanged<String> onElegirTipo;
  final VoidCallback onVolver;

  const PantallaTiposFutbolSala({
    super.key,
    required this.onElegirTipo,
    required this.onVolver,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BotonVolver(texto: 'Modalidades', onPressed: onVolver),
          const SizedBox(height: 15),
          const TituloPantalla(
            subtitulo: 'Fútbol Sala',
            titulo: 'Elige dónde jugar',
          ),
          const SizedBox(height: 12),
          const Text(
            'Selecciona el tipo de instalación.',
            style: TextStyle(color: textoSecundario),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: TarjetaModalidad(
                    icono: '01',
                    titulo: 'Pista',
                    descripcion: 'Fútbol sala al aire libre',
                    onTap: () => onElegirTipo('Pista'),
                  ),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: TarjetaModalidad(
                    icono: '02',
                    titulo: 'Pabellón',
                    descripcion: 'Fútbol sala en pista cubierta',
                    onTap: () => onElegirTipo('Pabellón'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
