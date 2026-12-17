import 'dart:ui';
import 'package:flutter/material.dart';

import '../theme/colores.dart';
import 'pantalla_campos.dart';
import 'pantalla_inicio.dart';
import 'pantalla_seccion.dart';

class GranadaFutbolApp extends StatefulWidget {
  const GranadaFutbolApp({super.key});

  @override
  State<GranadaFutbolApp> createState() => _GranadaFutbolAppState();
}

class _GranadaFutbolAppState extends State<GranadaFutbolApp> {
  int _pantallaActual = 0;

  static const _secciones = [
    (Icons.home_rounded, 'Inicio'),
    (Icons.place_rounded, 'Campos'),
    (Icons.calendar_month_rounded, 'Partidos'),
    (Icons.person_rounded, 'Perfil'),
  ];

  void _irA(int indice) => setState(() => _pantallaActual = indice);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondoOscuro,
      extendBody: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A100D),
              Color(0xFF0E1711),
              Color(0xFF0A100D),
            ],
          ),
        ),
        child: SafeArea(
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
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              decoration: BoxDecoration(
                color: fondoTarjeta.withValues(alpha: 0.38),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.14),
                  width: 0.8,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.30),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: NavigationBarTheme(
                data: NavigationBarThemeData(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  indicatorColor: acentoLima.withValues(alpha: 0.16),
                  labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
                  iconTheme: WidgetStateProperty.resolveWith(
                    (estados) => IconThemeData(
                      size: 22,
                      color: estados.contains(WidgetState.selected)
                          ? acentoLima
                          : textoSecundario,
                    ),
                  ),
                  labelTextStyle: WidgetStateProperty.resolveWith(
                    (estados) {
                      final seleccionado =
                          estados.contains(WidgetState.selected);
                      return TextStyle(
                        fontSize: 10,
                        letterSpacing: -0.1,
                        color:
                            seleccionado ? acentoLima : textoSecundario,
                        fontWeight: seleccionado
                            ? FontWeight.w700
                            : FontWeight.w500,
                      );
                    },
                  ),
                ),
                child: NavigationBar(
                  height: 56,
                  selectedIndex: _pantallaActual,
                  onDestinationSelected: _irA,
                  destinations: [
                    for (final (icono, texto) in _secciones)
                      NavigationDestination(icon: Icon(icono), label: texto),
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