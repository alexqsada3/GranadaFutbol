import 'package:flutter/material.dart';

// ─────────────────────────────────────────────
// COLORES DE GRANADAFÚTBOL
// ─────────────────────────────────────────────

const Color verdePrincipal = Color(0xFF24D477);
const Color verdeOscuro = Color(0xFF123A28);
const Color fondoOscuro = Color(0xFF0B1210);
const Color fondoTarjeta = Color(0xFF17231D);
const Color fondoTarjetaClaro = Color(0xFF203127);
const Color textoSecundario = Color(0xFFA8B9AE);
const Color bordeTarjeta = Color(0xFF2A4033);

ThemeData temaGranadaFutbol() {
  final esquema = ColorScheme.fromSeed(
    seedColor: verdePrincipal,
    brightness: Brightness.dark,
  ).copyWith(
    primary: verdePrincipal,
    surface: fondoTarjeta,
    onSurface: Colors.white,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: esquema,
    scaffoldBackgroundColor: fondoOscuro,
  );
}
