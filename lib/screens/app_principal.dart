import 'package:flutter/material.dart';

import '../theme/colores.dart';
import 'pantalla_campos.dart';
import 'pantalla_inicio.dart';
import 'pantalla_seccion.dart';

// ─────────────────────────────────────────────
// APLICACIÓN Y NAVEGACIÓN
// ─────────────────────────────────────────────

class GranadaFutbolApp extends StatefulWidget {
  const GranadaFutbolApp({super.key});

  @override
  State<GranadaFutbolApp> createState() => _GranadaFutbolAppState();
}

class _GranadaFutbolAppState extends State<GranadaFutbolApp> {
  int _pantallaActual = 0;

  static const _secciones = [
    (Icons.home, 'Inicio'),
    (Icons.place, 'Campos'),
    (Icons.date_range, 'Partidos'),
    (Icons.person, 'Perfil'),
  ];

  void _irA(int indice) => setState(() => _pantallaActual = indice);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondoOscuro,
      body: SafeArea(
        bottom: false,
        child: switch (_pantallaActual) {
          0 => PantallaInicio(
              irACampos: () => _irA(1),
              irAPartidos: () => _irA(2),
            ),
          1 => const PantallaCampos(),
          2 => const PantallaSeccion(
              icono: '⚽',
              titulo: 'Mis partidos',
              descripcion:
                  'Organiza partidos con tus amigos, prepara alineaciones y comparte cada encuentro.',
            ),
          _ => const PantallaSeccion(
              icono: '👤',
              titulo: 'Mi perfil',
              descripcion:
                  'Tu espacio personal para gestionar tu cuenta, amigos y actividad.',
            ),
        },
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: fondoTarjeta,
          elevation: 0,
          indicatorColor: verdePrincipal.withValues(alpha: 0.12),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          iconTheme: WidgetStateProperty.resolveWith(
            (estados) => IconThemeData(
              size: 25,
              color: estados.contains(WidgetState.selected)
                  ? verdePrincipal
                  : textoSecundario,
            ),
          ),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (estados) {
              final seleccionado = estados.contains(WidgetState.selected);
              return TextStyle(
                fontSize: 12,
                color: seleccionado ? verdePrincipal : textoSecundario,
                fontWeight: seleccionado ? FontWeight.bold : FontWeight.normal,
              );
            },
          ),
        ),
        child: NavigationBar(
          selectedIndex: _pantallaActual,
          onDestinationSelected: _irA,
          destinations: [
            for (final (icono, texto) in _secciones)
              NavigationDestination(icon: Icon(icono), label: texto),
          ],
        ),
      ),
    );
  }
}
