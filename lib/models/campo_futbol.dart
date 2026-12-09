// ─────────────────────────────────────────────
// MODELO DE CAMPO
// ─────────────────────────────────────────────

class CampoFutbol {
  final String nombre;
  final String ubicacion;
  final String descripcion;
  final String enlace;
  final bool reservaDirecta;
  final bool pendienteVerificacion;

  const CampoFutbol({
    required this.nombre,
    required this.ubicacion,
    required this.descripcion,
    required this.enlace,
    this.reservaDirecta = true,
    this.pendienteVerificacion = false,
  });
}
