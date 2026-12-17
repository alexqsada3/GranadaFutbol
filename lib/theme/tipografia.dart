import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colores.dart';

// ─────────────────────────────────────────────
// TIPOGRAFÍA DEPORTIVA / MODERNA
// ─────────────────────────────────────────────

TextTheme textoGranadaFutbol() {
  final base = GoogleFonts.interTextTheme();

  return base.copyWith(
    // Titulares enormes (Inicio, títulos de pantalla)
    headlineLarge: GoogleFonts.barlowCondensed(
      fontSize: 40,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
      color: Colors.white,
    ),
    // Subtítulos y cabeceras de sección
    headlineMedium: GoogleFonts.barlowCondensed(
      fontSize: 30,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.3,
      color: Colors.white,
    ),
    // Títulos de tarjeta (nombre del campo, modalidad)
    titleLarge: GoogleFonts.barlowCondensed(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.2,
      color: Colors.white,
    ),
    titleMedium: GoogleFonts.barlowCondensed(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.2,
      color: Colors.white,
    ),
    // Texto normal
    bodyLarge: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: Colors.white,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: textoSecundario,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: textoSecundario,
    ),
    // Etiquetas y botones
    labelLarge: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.4,
    ),
    labelMedium: GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.6,
    ),
  );
}