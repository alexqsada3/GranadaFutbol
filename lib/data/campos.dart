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
          lat: 37.19070,
          lng: -3.59960,
        ),
        CampoFutbol(
          nombre: 'Estadio de la Juventud',
          ubicacion: 'Camino de Ronda · Granada',
          descripcion: 'Fútbol 5 · Césped artificial',
          enlace: reservasJuventud,
          imagen: 'assets/images/campos/volta_estadio_juventud.jpg',
          lat: 37.18424,
          lng: -3.61584,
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
          lat: 37.18385,
          lng: -3.60720,
        ),
        CampoFutbol(
          nombre: 'UGR Cartuja',
          ubicacion: 'Cartuja · Granada',
          descripcion: 'Campo de fútbol 7',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/f7_ugr_cartuja.jpg',
          lat: 37.19120,
          lng: -3.60010,
        ),
        CampoFutbol(
          nombre: 'Ciudad Deportiva Diputación',
          ubicacion: 'Armilla · Granada',
          descripcion: 'Fútbol 7 · Césped artificial',
          enlace: reservasDiputacion,
          imagen: 'assets/images/campos/f7_diputacion.jpg',
          lat: 37.14490,
          lng: -3.62230,
        ),
        CampoFutbol(
          nombre: 'CD Soccer Club Granada',
          ubicacion: 'Granada',
          descripcion: 'Consultar alquiler de fútbol 7',
          enlace: webSoccerClub,
          imagen: 'assets/images/campos/f7_soccer_club.jpg',
          lat: 37.15580,
          lng: -3.58250,
          reservaDirecta: false,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Paquillo Fernández',
          ubicacion: 'Granada capital',
          descripcion: 'Fútbol 7 · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/f7_paquillo_fernandez.jpg',
          lat: 37.18280,
          lng: -3.61820,
          pendienteVerificacion: true,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Casería de Montijo',
          ubicacion: 'Granada capital',
          descripcion: 'Fútbol 7 · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/f7_caseria_montijo.jpg',
          lat: 37.19708,
          lng: -3.59972,
          pendienteVerificacion: true,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Félix Rodríguez de la Fuente',
          ubicacion: 'Granada capital',
          descripcion: 'Fútbol 7 · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/f7_felix_rodriguez.jpg',
          lat: 37.15295,
          lng: -3.60610,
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
          lat: 37.18395,
          lng: -3.60780,
        ),
        CampoFutbol(
          nombre: 'UGR Cartuja',
          ubicacion: 'Cartuja · Granada',
          descripcion: 'Campo de fútbol 11',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/f11_ugr_cartuja.jpg',
          lat: 37.19150,
          lng: -3.60040,
        ),
        CampoFutbol(
          nombre: 'Ciudad Deportiva Diputación',
          ubicacion: 'Armilla · Granada',
          descripcion: 'Fútbol 11 · Césped artificial',
          enlace: reservasDiputacion,
          imagen: 'assets/images/campos/f11_diputacion.jpg',
          lat: 37.14440,
          lng: -3.62180,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Molino Nuevo',
          ubicacion: 'Granada capital',
          descripcion: 'Fútbol 11 · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/f11_molino_nuevo.jpg',
          lat: 37.20889,
          lng: -3.60889,
          pendienteVerificacion: true,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Parque Nueva Granada',
          ubicacion: 'Granada capital',
          descripcion: 'Fútbol 11 · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/f11_parque_nueva_granada.jpg',
          lat: 37.20720,
          lng: -3.59609,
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
          lat: 37.18352,
          lng: -3.60615,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Casería de Montijo',
          ubicacion: 'Granada capital',
          descripcion: 'Pista exterior · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/pista_caseria_montijo.jpg',
          lat: 37.19715,
          lng: -3.59985,
          pendienteVerificacion: true,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Molino Nuevo',
          ubicacion: 'Granada capital',
          descripcion: 'Pista exterior · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/pista_molino_nuevo.jpg',
          lat: 37.20875,
          lng: -3.60870,
          pendienteVerificacion: true,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Parque Nueva Granada',
          ubicacion: 'Granada capital',
          descripcion: 'Pista exterior · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/pista_parque_nueva_granada.jpg',
          lat: 37.20735,
          lng: -3.59625,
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
          lat: 37.18310,
          lng: -3.60540,
        ),
        CampoFutbol(
          nombre: 'Pabellón Fuentenueva 2',
          ubicacion: 'Fuentenueva · Granada',
          descripcion: 'Fútbol sala · Pabellón cubierto',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/pabellon_fuentenueva_2.jpg',
          lat: 37.18285,
          lng: -3.60515,
        ),
        CampoFutbol(
          nombre: 'Pabellón UGR Cartuja',
          ubicacion: 'Cartuja · Granada',
          descripcion: 'Fútbol sala · Pabellón cubierto',
          enlace: reservasUgr,
          imagen: 'assets/images/campos/pabellon_ugr_cartuja.jpg',
          lat: 37.19045,
          lng: -3.59880,
        ),
        CampoFutbol(
          nombre: 'Ciudad Deportiva Diputación',
          ubicacion: 'Armilla · Granada',
          descripcion: 'Fútbol sala · Instalación cubierta',
          enlace: reservasDiputacion,
          imagen: 'assets/images/campos/pabellon_diputacion.jpg',
          lat: 37.14590,
          lng: -3.62120,
        ),
        CampoFutbol(
          nombre: 'Polideportivo Paquillo Fernández',
          ubicacion: 'Granada capital',
          descripcion: 'Pabellón · Pendiente de confirmar',
          enlace: reservasAyuntamiento,
          imagen: 'assets/images/campos/pabellon_paquillo_fernandez.jpg',
          lat: 37.18223,
          lng: -3.61874,
          pendienteVerificacion: true,
        ),
      ];

    default:
      return const [];
  }
}