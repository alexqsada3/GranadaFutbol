import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/campos.dart';
import '../models/campo_futbol.dart';
import '../theme/colores.dart';
import '../widgets/componentes.dart';
import 'pantalla_detalle_campo.dart';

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
  late final PageController _pageController;
  late final PageController _heroController;
  Timer? _timer;

  int _paginaActual = 0;
  int _heroActual = 0;

  late final List<CampoFutbol> _destacados = [
    ...obtenerCampos('Fútbol 7').take(2),
    ...obtenerCampos('Fútbol Volta').take(1),
    ...obtenerCampos('Fútbol 11').take(1),
    ...obtenerCampos('Pabellón').take(1),
  ];

  @override
  void initState() {
    super.initState();
    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _pageController = PageController(viewportFraction: 0.92);
    _heroController = PageController(viewportFraction: 0.94);

    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted) return;
      final next = (_paginaActual + 1) % _destacados.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    _heroController.dispose();
    _shineController.dispose();
    super.dispose();
  }

  String get _saludo {
    final h = DateTime.now().hour;
    if (h < 12) return 'Buenos días';
    if (h < 20) return 'Buenas tardes';
    return 'Buenas noches';
  }

  int get _totalInstalaciones {
    return [
      'Fútbol Volta',
      'Fútbol 7',
      'Fútbol 11',
      'Pista',
      'Pabellón',
    ].fold<int>(0, (acc, m) => acc + obtenerCampos(m).length);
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
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 120),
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
                            'FÚTBOL AMATEUR · GRANADA',
                            style: GoogleFonts.barlowCondensed(
                              color: acentoLima,
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 2.6,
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
              const SizedBox(height: 26),
              _FadeSlideIn(
                delay: 180,
                child: Text(
                  '$_saludo.\n¿Dónde jugamos hoy?',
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
                  'Encuentra campos, pistas y pabellones en Granada y organiza el partido con tus amigos.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: textoSecundario),
                ),
              ),
              const SizedBox(height: 16),
              _FadeSlideIn(
                delay: 280,
                child: Row(
                  children: [
                    _PuntoNeon(),
                    const SizedBox(width: 8),
                    Text(
                      '$_totalInstalaciones instalaciones disponibles ahora',
                      style: const TextStyle(
                        color: textoSecundario,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              // CARRUSEL HERO MANUAL
              _FadeSlideIn(
                delay: 320,
                child: SizedBox(
                  height: 280,
                  child: PageView(
                    controller: _heroController,
                    physics: const BouncingScrollPhysics(),
                    onPageChanged: (i) => setState(() => _heroActual = i),
                    children: [
                      _HeroCard(
                        etiqueta: 'EXPLORA GRANADA',
                        titulo: 'Encuentra tu\ncampo ideal',
                        subtitulo:
                            'Fútbol sala, fútbol 5,\nfútbol 7 y fútbol 11.',
                        accion: 'EXPLORAR CAMPOS',
                        onTap: widget.irACampos,
                        shineController: _shineController,
                      ),
                      _HeroCard(
                        etiqueta: 'NUEVO PARTIDO',
                        titulo: 'Crea tu partido\npersonalizado',
                        subtitulo:
                            'Elige modalidad, campo,\nfecha, hora y plazas.',
                        accion: 'CREAR PARTIDO',
                        onTap: widget.irAPartidos,
                        shineController: _shineController,
                      ),
                      _HeroCard(
                        etiqueta: 'ORGANIZA',
                        titulo: 'Gestiona tus\npartidos',
                        subtitulo:
                            'Consulta tus encuentros\ncreados y su cuenta atrás.',
                        accion: 'MIS PARTIDOS',
                        onTap: widget.irAPartidos,
                        shineController: _shineController,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              _Indicadores(total: 3, actual: _heroActual),

              const SizedBox(height: 26),

              // CAMPOS DESTACADOS
              _FadeSlideIn(
                delay: 360,
                child: Row(
                  children: [
                    Text(
                      'CAMPOS DESTACADOS',
                      style: GoogleFonts.barlowCondensed(
                        color: acentoLima,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2.2,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${_paginaActual + 1}/${_destacados.length}',
                      style: const TextStyle(
                        color: textoSecundario,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _FadeSlideIn(
                delay: 400,
                child: SizedBox(
                  height: 170,
                  child: PageView.builder(
                    controller: _pageController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: _destacados.length,
                    onPageChanged: (i) => setState(() => _paginaActual = i),
                    itemBuilder: (context, index) {
                      final campo = _destacados[index];
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: _TarjetaDestacada(
                          campo: campo,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  PantallaDetalleCampo(campo: campo),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _Indicadores(
                total: _destacados.length,
                actual: _paginaActual,
              ),

              const SizedBox(height: 22),

              _FadeSlideIn(
                delay: 460,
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
// TARJETA HERO DE CRISTAL CON SHINE
// ─────────────────────────────────────────────

class _HeroCard extends StatefulWidget {
  final String etiqueta;
  final String titulo;
  final String subtitulo;
  final String accion;
  final VoidCallback onTap;
  final AnimationController shineController;

  const _HeroCard({
    required this.etiqueta,
    required this.titulo,
    required this.subtitulo,
    required this.accion,
    required this.onTap,
    required this.shineController,
  });

  @override
  State<_HeroCard> createState() => _HeroCardState();
}

class _HeroCardState extends State<_HeroCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: GestureDetector(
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
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          EtiquetaVerde(widget.etiqueta),
                          const SizedBox(height: 18),
                          Text(
                            widget.titulo,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              height: 33 / 28,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            widget.subtitulo,
                            style: const TextStyle(color: textoSecundario),
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              Text(
                                widget.accion,
                                style: const TextStyle(
                                  color: acentoLima,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Icon(Icons.arrow_forward,
                                  color: acentoLima),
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
      ),
    );
  }
}

// ─────────────────────────────────────────────
// LOGO GF CON ROTACIÓN 3D Y CRISTAL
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
// TARJETA DE CAMPO DESTACADO
// ─────────────────────────────────────────────

class _TarjetaDestacada extends StatelessWidget {
  final CampoFutbol campo;
  final VoidCallback onTap;

  const _TarjetaDestacada({
    required this.campo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              campo.imagen,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (_, __, ___) =>
                  const ColoredBox(color: fondoTarjeta),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.10),
                    fondoOscuro.withValues(alpha: 0.95),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    campo.nombre,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.barlowCondensed(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    campo.ubicacion,
                    style: const TextStyle(
                      color: textoSecundario,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: fondoTarjeta.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.10),
                      ),
                    ),
                    child: Text(
                      campo.descripcion,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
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

// ─────────────────────────────────────────────
// INDICADORES DEL CARRUSEL
// ─────────────────────────────────────────────

class _Indicadores extends StatelessWidget {
  final int total;
  final int actual;

  const _Indicadores({required this.total, required this.actual});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final activo = i == actual;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 6,
          width: activo ? 22 : 8,
          decoration: BoxDecoration(
            color: activo
                ? acentoLima
                : Colors.white.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(50),
          ),
        );
      }),
    );
  }
}

// ─────────────────────────────────────────────
// PUNTO NEÓN LATIENDO
// ─────────────────────────────────────────────

class _PuntoNeon extends StatefulWidget {
  @override
  State<_PuntoNeon> createState() => _PuntoNeonState();
}

class _PuntoNeonState extends State<_PuntoNeon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween(begin: 0.4, end: 1.0).animate(_controller),
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: acentoLima,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: acentoLima.withValues(alpha: 0.6),
              blurRadius: 8,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// BOTÓN "MIS PARTIDOS" DE CRISTAL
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
// FONDO DEPORTIVO: LÍNEAS DE CAMPO
// ─────────────────────────────────────────────

class _CampoPainter extends CustomPainter {
  const _CampoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = verdePrincipal.withValues(alpha: 0.18)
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