import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/colores.dart';
import 'componentes.dart';

class TarjetaModalidad extends StatelessWidget {
  final String icono;
  final String titulo;
  final String descripcion;
  final VoidCallback? onTap;
  final int variante;

  const TarjetaModalidad({
    super.key,
    required this.icono,
    required this.titulo,
    required this.descripcion,
    this.onTap,
    this.variante = 0,
  });

  @override
  Widget build(BuildContext context) {
    return TarjetaBase(
      onTap: onTap,
      radio: 26,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Stack(
          fit: StackFit.expand,
          children: [
            IgnorePointer(
              child: CustomPaint(
                painter: _CampoZonaPainter(variante: variante),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 4,
                    decoration: BoxDecoration(
                      color: acentoLima,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          titulo,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.barlowCondensed(
                            color: Colors.white,
                            fontSize: 30,
                            height: 1.0,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          descripcion,
                          style: const TextStyle(
                            color: textoSecundario,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Center(
                    child: Icon(
                      Icons.chevron_right,
                      color: acentoLima,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CampoZonaPainter extends CustomPainter {
  final int variante;

  const _CampoZonaPainter({required this.variante});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = verdeOscuro.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    switch (variante % 4) {
      case 0:
        // FÚTBOL SALA: círculo pequeño + línea vertical más larga
        final cx = w * 0.82;
        final cy = h * 0.50;
        final radio = h * 0.28;
        canvas.drawCircle(Offset(cx, cy), radio, paint);
        canvas.drawLine(
          Offset(cx, -h * 0.10), // más larga por arriba
          Offset(cx, h * 1.10),  // más larga por abajo
          paint,
        );
        break;

      case 1:
        // FÚTBOL VOLTA: área grande y pequeña compactas
        final areaLeft = w * 0.74;
        final areaTop = h * 0.22;
        final areaBottom = h * 0.78;
        final areaRight = w * 0.98;

        canvas.drawLine(
          Offset(areaLeft, areaTop),
          Offset(areaLeft, areaBottom),
          paint,
        );
        canvas.drawLine(
          Offset(areaLeft, areaTop),
          Offset(areaRight, areaTop),
          paint,
        );
        canvas.drawLine(
          Offset(areaLeft, areaBottom),
          Offset(areaRight, areaBottom),
          paint,
        );

        final smallLeft = w * 0.84;
        final smallTop = h * 0.38;
        final smallBottom = h * 0.62;
        canvas.drawLine(
          Offset(smallLeft, smallTop),
          Offset(smallLeft, smallBottom),
          paint,
        );
        canvas.drawLine(
          Offset(smallLeft, smallTop),
          Offset(areaRight, smallTop),
          paint,
        );
        canvas.drawLine(
          Offset(smallLeft, smallBottom),
          Offset(areaRight, smallBottom),
          paint,
        );
        break;

      case 2:
        // FÚTBOL 7: esquina compacta + arco de córner
        final cornerX = w * 0.76;
        final cornerY = h * 0.24;
        canvas.drawLine(
          Offset(cornerX, h * 0.10),
          Offset(cornerX, h * 0.90),
          paint,
        );
        canvas.drawLine(
          Offset(cornerX, cornerY),
          Offset(w * 0.98, cornerY),
          paint,
        );
        canvas.drawArc(
          Rect.fromCircle(
            center: Offset(cornerX, cornerY),
            radius: h * 0.18,
          ),
          0,
          1.5708,
          false,
          paint,
        );
        break;

      default:
        // FÚTBOL 11: línea de gol, área y semicírculo compactos
        final lineaGolX = w * 0.78;
        canvas.drawLine(
          Offset(lineaGolX, h * 0.10),
          Offset(lineaGolX, h * 0.90),
          paint,
        );

        final areaLeft = w * 0.86;
        final areaTop = h * 0.24;
        final areaBottom = h * 0.76;

        canvas.drawLine(
          Offset(areaLeft, areaTop),
          Offset(areaLeft, areaBottom),
          paint,
        );
        canvas.drawLine(
          Offset(areaLeft, areaTop),
          Offset(w * 0.99, areaTop),
          paint,
        );
        canvas.drawLine(
          Offset(areaLeft, areaBottom),
          Offset(w * 0.99, areaBottom),
          paint,
        );

        final radio = h * 0.16;
        final centroArco = Offset(areaLeft, h * 0.5);
        canvas.drawArc(
          Rect.fromCircle(center: centroArco, radius: radio),
          1.5708,
          3.1416,
          false,
          paint,
        );
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _CampoZonaPainter oldDelegate) =>
      oldDelegate.variante != variante;
}