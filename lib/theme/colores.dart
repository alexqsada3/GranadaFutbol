import 'package:flutter/material.dart';
import 'tipografia.dart';

// ─────────────────────────────────────────────
// COLORES DE GRANADAFÚTBOL
// Paleta activa: Verde césped + lima eléctrico
// ─────────────────────────────────────────────

const Color verdePrincipal = Color(0xFF32D74B);
const Color verdeOscuro = Color(0xFF123A22);
const Color fondoOscuro = Color(0xFF0B1210);
const Color fondoTarjeta = Color(0xFF132019);
const Color fondoTarjetaClaro = Color(0xFF1C2E24);
const Color textoSecundario = Color(0xFFA8B9AE);
const Color bordeTarjeta = Color(0xFF2A4033);

// Acento secundario (badges, "Nuevo", notificaciones...)
const Color acentoLima = Color(0xFFD4FF3F);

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