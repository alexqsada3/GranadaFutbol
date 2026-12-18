class CampoFutbol {
  final String nombre;
  final String ubicacion;
  final String descripcion;
  final String enlace;
  final String imagen;
  final double lat;
  final double lng;
  final bool reservaDirecta;
  final bool pendienteVerificacion;

  const CampoFutbol({
    required this.nombre,
    required this.ubicacion,
    required this.descripcion,
    required this.enlace,
    required this.imagen,
    required this.lat,
    required this.lng,
    this.reservaDirecta = true,
    this.pendienteVerificacion = false,
  });
}