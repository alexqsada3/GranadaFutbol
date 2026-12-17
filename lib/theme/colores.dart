import 'package:flutter/material.dart';
import 'tipografia.dart';

// ─────────────────────────────────────────────
// COLORES DE GRANADAFÚTBOL
// Paleta simplificada: verde césped + fondo oscuro
// Amarillo neón solo para detalles
// ─────────────────────────────────────────────

// Verde principal (césped / acción)
const Color verdePrincipal = Color(0xFF32D74B);

// Verde oscuro para iconos y contenedores de acento (mismo matiz, más oscuro)
const Color verdeOscuro = Color(0xFF143B24);

// Fondos (casi negro con un toque verde, sin muchos tonos)
const Color fondoOscuro = Color(0xFF0A100D);
const Color fondoTarjeta = Color(0xFF111A14);
const Color fondoTarjetaClaro = Color(0xFF17241B);

// Texto
const Color textoSecundario = Color(0xFFA8B9AE);

// Bordes
const Color bordeTarjeta = Color(0xFF233529);

// Amarillo neón (solo detalles: etiquetas, badges, flechas, acentos)
const Color acentoLima = Color(0xFFE6FF3F);

// Degradado de fondo sutil para que el cristal se note
const LinearGradient fondoDegradado = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color(0xFF0A100D),
    Color(0xFF0E1711),
    Color(0xFF0A100D),
  ],
);

// ─────────────────────────────────────────────
// TEMA
// ─────────────────────────────────────────────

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
    textTheme: textoGranadaFutbol(),
  );
}