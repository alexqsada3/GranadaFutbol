import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/colores.dart';
import '../widgets/componentes.dart';

class PantallaInicio extends StatefulWidget {
  final VoidCallback irACampos;
  final VoidCallback irAPartidos;

  const PantallaInicio({
    super.key,
    required this.irACampos,
    required this.irAPartidos,
  });

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shineController;

  @override
  void initState() {
    super.initState();
    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _shineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(painter: _CampoPainter()),
          ),
        ),
        SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 110),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _FadeSlideIn(
                          delay: 0,
                          child: Text(
                            'GRANADA',
                            style: GoogleFonts.barlowCondensed(
                              color: acentoLima,
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 3,
                            ),
                          ),
                        ),
                        _FadeSlideIn(
                          delay: 60,
                          child: Text(
                            'FÚTBOL',
                            style: GoogleFonts.barlowCondensed(
                              color: Colors.white,
                              fontSize: 38,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _FadeSlideIn(
                    delay: 120,
                    child: _LogoGFAnimado(),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              _FadeSlideIn(
                delay: 180,
                child: Text(
                  'Tu próximo partido\nempieza aquí.',
                  style: GoogleFonts.barlowCondensed(
                    color: Colors.white,
                    fontSize: 42,
                    height: 1.0,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _FadeSlideIn(
                delay: 240,
                child: Text(
                  'Encuentra campos en Granada y organiza partidos con tus amigos.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: textoSecundario),
                ),
              ),
              const SizedBox(height: 24),
              _FadeSlideIn(
                delay: 300,
                child: _TarjetaPrincipal(
                  onTap: widget.irACampos,
                  shineController: _shineController,
                ),
              ),
              const SizedBox(height: 16),
              _FadeSlideIn(
                delay: 360,
                child: _BotonMisPartidos(onPressed: widget.irAPartidos),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// LOGO GF CON ROTACIÓN 3D Y CRISTAL LIGERO
// ─────────────────────────────────────────────

class _LogoGFAnimado extends StatefulWidget {
  @override
  State<_LogoGFAnimado> createState() => _LogoGFAnimadoState();
}

class _LogoGFAnimadoState extends State<_LogoGFAnimado>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeOutCubic.transform(_controller.value);
        final angle = (1 - t) * math.pi / 2;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angle),
          child: child,
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: fondoTarjeta.withValues(alpha: 0.20),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.14),
                width: 0.8,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.20),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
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
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// TARJETA PRINCIPAL DE CRISTAL LIGERO CON SHINE
// ─────────────────────────────────────────────

class _TarjetaPrincipal extends StatefulWidget {
  final VoidCallback onTap;
  final AnimationController shineController;

  const _TarjetaPrincipal({
    required this.onTap,
    required this.shineController,
  });

  @override
  State<_TarjetaPrincipal> createState() => _TarjetaPrincipalState();
}

class _TarjetaPrincipalState extends State<_TarjetaPrincipal> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                color: fondoTarjeta.withValues(alpha: 0.20),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.14),
                  width: 0.8,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.20),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  const Padding(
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
                        SizedBox(height: 28),
                        Row(
                          children: [
                            Text(
                              'EXPLORAR CAMPOS',
                              style: TextStyle(
                                color: acentoLima,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                            SizedBox(width: 10),
                            Icon(Icons.arrow_forward, color: acentoLima),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Positioned.fill(
                    child: IgnorePointer(
                      child: AnimatedBuilder(
                        animation: widget.shineController,
                        builder: (context, _) {
                          final t = widget.shineController.value;
                          final offset = -1.0 + t * 2.4;
                          return ShaderMask(
                            blendMode: BlendMode.srcATop,
                            shaderCallback: (rect) {
                              return LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.transparent,
                                  Colors.white.withValues(alpha: 0.10),
                                  Colors.transparent,
                                ],
                                stops: [
                                  (offset - 0.2).clamp(0.0, 1.0),
                                  offset.clamp(0.0, 1.0),
                                  (offset + 0.2).clamp(0.0, 1.0),
                                ],
                              ).createShader(rect);
                            },
                            child: const SizedBox.expand(),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// BOTÓN "MIS PARTIDOS" DE CRISTAL LIGERO
// ─────────────────────────────────────────────

class _BotonMisPartidos extends StatelessWidget {
  final VoidCallback onPressed;

  const _BotonMisPartidos({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: fondoTarjeta.withValues(alpha: 0.20),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.14),
              width: 0.8,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.20),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: onPressed,
              splashColor: acentoLima.withValues(alpha: 0.10),
              highlightColor: acentoLima.withValues(alpha: 0.05),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('⚽', style: TextStyle(fontSize: 18)),
                    const SizedBox(width: 8),
                    const Text(
                      'Mis partidos',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 10),
                    _BadgePop(),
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

class _BadgePop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.elasticOut,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: acentoLima.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Text(
          'PRÓXIMAMENTE',
          style: GoogleFonts.barlowCondensed(
            color: acentoLima,
            fontWeight: FontWeight.w800,
            fontSize: 11,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ANIMACIÓN DE ENTRADA (FADE + SLIDE)
// ─────────────────────────────────────────────

class _FadeSlideIn extends StatefulWidget {
  final Widget child;
  final int delay;

  const _FadeSlideIn({required this.child, this.delay = 0});

  @override
  State<_FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<_FadeSlideIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

// ─────────────────────────────────────────────
// FONDO DEPORTIVO: LÍNEAS DE CAMPO MÁS VISIBLES
// ─────────────────────────────────────────────

class _CampoPainter extends CustomPainter {
  const _CampoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = verdePrincipal.withValues(alpha: 0.18) // más visibles
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final centro = Offset(size.width * 0.85, size.height * 0.28);
    canvas.drawCircle(centro, size.width * 0.26, paint);

    canvas.drawLine(
      Offset(0, size.height * 0.28),
      Offset(size.width, size.height * 0.28),
      paint,
    );

    final rectArea = RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.45, size.height * 0.62, size.width * 0.8,
          size.height * 0.22),
      const Radius.circular(24),
    );
    canvas.drawRRect(rectArea, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}