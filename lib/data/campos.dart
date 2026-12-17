import '../models/campo_futbol.dart';

// ─────────────────────────────────────────────
// ENLACES DE RESERVA
// ─────────────────────────────────────────────

const String reservasUgr = 'https://deportes.ugr.es/instalaciones/reserva';

const String reservasDiputacion =
    'https://dipgradeportes.deporweb.net/zones/activities';

const String reservasAyuntamiento =
    'https://sededeportes.granada.org/cgi-bin/inFini';

const String reservasJuventud =
    'https://sporttia.com/centros/estadio-de-la-juventud-de-granada';

// TODO: Actualizar a la nueva web de Campus Soccer Serrallo
const String webSoccerClub = 'https://gratis-5681059.webadorsite.com/';

// ─────────────────────────────────────────────
// CATÁLOGO DE INSTALACIONES
// ─────────────────────────────────────────────

List<CampoFutbol> obtenerCampos(String modalidad) {
  switch (modalidad) {
    case 'Fútbol Volta':
      return const [
        CampoFutbol(
          nombre: 'UGR Cartuja',
          ubicacion: 'Cartuja · Granada',
          descripcion: 'Fútbol 5 · Césped artificial',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/volta_ugr_cartuja.jpg',
        ),
        CampoFutbol(
          nombre: 'Estadio de la Juventud',
          ubicacion: 'Camino de Ronda · Granada',
          descripcion: 'Fútbol 5 · Césped artificial',
          enlace: reservasJuventud,
          imagen: 'assets/images/campos/volta_estadio_juventud.jpg',
        ),
      ];

    case 'Fútbol 7':
      return const [
        CampoFutbol(
          nombre: 'UGR Fuentenueva',
          ubicacion: 'Fuentenueva · Granada',
          descripcion: 'Campo de fútbol 7',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/f7_ugr_fuentenueva.jpg',
        ),
        CampoFutbol(
          nombre: 'UGR Cartuja',
          ubicacion: 'Cartuja · Granada',
          descripcion: 'Campo de fútbol 7',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/f7_ugr_cartuja.jpg',
        ),
        CampoFutbol(
          nombre: 'Ciudad Deportiva Diputación',
          ubicacion: 'Armilla · Granada',
          descripcion: 'Fútbol 7 · Césped artificial',
          enlace: reservasDiputacion,
          imagen: 'assets/images/campos/f7_diputacion.jpg',
        ),
        CampoFutbol(
          nombre: 'CD Soccer Club Granada',
          ubicacion: 'Granada',
          descripcion: 'Consultar alquiler de fútbol 7',
          enlace: webSoccerClub,
          imagen: 'assets/images/campos/f7_soccer_club.jpg',
          reservaDirecta: false,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Paquillo Fernández',
          ubicacion: 'Granada capital',
          descripcion: 'Fútbol 7 · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/f7_paquillo_fernandez.jpg',
          pendienteVerificacion: true,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Casería de Montijo',
          ubicacion: 'Granada capital',
          descripcion: 'Fútbol 7 · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/f7_caseria_montijo.jpg',
          pendienteVerificacion: true,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Félix Rodríguez de la Fuente',
          ubicacion: 'Granada capital',
          descripcion: 'Fútbol 7 · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/f7_felix_rodriguez.jpg',
          pendienteVerificacion: true,
        ),
      ];

    case 'Fútbol 11':
      return const [
        CampoFutbol(
          nombre: 'UGR Fuentenueva',
          ubicacion: 'Fuentenueva · Granada',
          descripcion: 'Campo de fútbol 11',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/f11_ugr_fuentenueva.jpg',
        ),
        CampoFutbol(
          nombre: 'UGR Cartuja',
          ubicacion: 'Cartuja · Granada',
          descripcion: 'Campo de fútbol 11',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/f11_ugr_cartuja.jpg',
        ),
        CampoFutbol(
          nombre: 'Ciudad Deportiva Diputación',
          ubicacion: 'Armilla · Granada',
          descripcion: 'Fútbol 11 · Césped artificial',
          enlace: reservasDiputacion,
          imagen: 'assets/images/campos/f11_diputacion.jpg',
        ),
        CampoFutbol(
          nombre: 'Polideportivo Molino Nuevo',
          ubicacion: 'Granada capital',
          descripcion: 'Fútbol 11 · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/f11_molino_nuevo.jpg',
          pendienteVerificacion: true,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Parque Nueva Granada',
          ubicacion: 'Granada capital',
          descripcion: 'Fútbol 11 · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/f11_parque_nueva_granada.jpg',
          pendienteVerificacion: true,
        ),
      ];

    case 'Pista':
      return const [
        CampoFutbol(
          nombre: 'Pistas exteriores UGR Fuentenueva',
          ubicacion: 'Fuentenueva · Granada',
          descripcion: 'Fútbol sala · Pista exterior',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/pista_ugr_fuentenueva.jpg',
        ),
        CampoFutbol(
          nombre: 'Polideportivo Casería de Montijo',
          ubicacion: 'Granada capital',
          descripcion: 'Pista exterior · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/pista_caseria_montijo.jpg',
          pendienteVerificacion: true,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Molino Nuevo',
          ubicacion: 'Granada capital',
          descripcion: 'Pista exterior · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/pista_molino_nuevo.jpg',
          pendienteVerificacion: true,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Parque Nueva Granada',
          ubicacion: 'Granada capital',
          descripcion: 'Pista exterior · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/pista_parque_nueva_granada.jpg',
          pendienteVerificacion: true,
        ),
      ];

    case 'Pabellón':
      return const [
        CampoFutbol(
          nombre: 'Pabellón Fuentenueva 1',
          ubicacion: 'Fuentenueva · Granada',
          descripcion: 'Fútbol sala · Pabellón cubierto',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/pabellon_fuentenueva_1.jpg',
        ),
        CampoFutbol(
          nombre: 'Pabellón Fuentenueva 2',
          ubicacion: 'Fuentenueva · Granada',
          descripcion: 'Fútbol sala · Pabellón cubierto',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/pabellon_fuentenueva_2.jpg',
        ),
        CampoFutbol(
          nombre: 'Pabellón UGR Cartuja',
          ubicacion: 'Cartuja · Granada',
          descripcion: 'Fútbol sala · Pabellón cubierto',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/pabellon_ugr_cartuja.jpg',
        ),
        CampoFutbol(
          nombre: 'Ciudad Deportiva Diputación',
          ubicacion: 'Armilla · Granada',
          descripcion: 'Fútbol sala · Instalación cubierta',
          enlace: reservasDiputacion,
          imagen: 'assets/images/campos/pabellon_diputacion.jpg',
        ),
        CampoFutbol(
          nombre: 'Polideportivo Paquillo Fernández',
          ubicacion: 'Granada capital',
          descripcion: 'Pabellón · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/pabellon_paquillo_fernandez.jpg',
          pendienteVerificacion: true,
        ),
      ];

    default:
      return const [];
  }
}