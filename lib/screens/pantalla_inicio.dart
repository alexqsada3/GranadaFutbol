import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/colores.dart';
import '../widgets/componentes.dart';

// ─────────────────────────────────────────────
// INICIO
// ─────────────────────────────────────────────

class PantallaInicio extends StatelessWidget {
  final VoidCallback irACampos;
  final VoidCallback irAPartidos;

  const PantallaInicio({
    super.key,
    required this.irACampos,
    required this.irAPartidos,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 18),

          // Cabecera: GRANADA / FÚTBOL + logo GF
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GRANADA',
                      style: GoogleFonts.barlowCondensed(
                        color: verdePrincipal,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 3,
                      ),
                    ),
                    Text(
                      'FÚTBOL',
                      style: GoogleFonts.barlowCondensed(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: fondoTarjetaClaro,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  'GF',
                  style: GoogleFonts.barlowCondensed(
                    color: verdePrincipal,
                    fontWeight: FontWeight.w900,
                    fontSize: 22,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 35),

          Text(
            'Tu próximo partido\nempieza aquí.',
            style: GoogleFonts.barlowCondensed(
              color: Colors.white,
              fontSize: 42,
              height: 42 / 42,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            'Encuentra campos en Granada y organiza partidos con tus amigos.',
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: textoSecundario),
          ),

          const SizedBox(height: 30),

          // Tarjeta grande "Encuentra tu campo ideal"
          Expanded(
            child: TarjetaBase(
              radio: 26,
              onTap: irACampos,
              gradiente: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF214B32), fondoTarjeta],
              ),
              child: const Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EtiquetaVerde('EXPLORA GRANADA'),
                    SizedBox(height: 22),
                    Text(
                      'Encuentra tu\ncampo ideal',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        height: 33 / 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Fútbol sala, fútbol 5,\nfútbol 7 y fútbol 11.',
                      style: TextStyle(color: textoSecundario),
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Text(
                          'EXPLORAR CAMPOS',
                          style: TextStyle(
                            color: verdePrincipal,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.arrow_forward, color: verdePrincipal),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 60,
            child: OutlinedButton(
              onPressed: irAPartidos,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: bordeTarjeta),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Text(
                '⚽  Mis partidos',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}