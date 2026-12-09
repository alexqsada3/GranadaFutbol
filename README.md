# GranadaFútbol (Flutter)

Migración a Flutter/Dart de la app Android (Kotlin + Jetpack Compose) `GranadaFutbol`.

## Puesta en marcha

1. Abre la carpeta en VS Code (**File → Open Folder**) con las extensiones *Flutter* y *Dart*.
2. **Solo la primera vez**, genera las carpetas de plataforma y descarga dependencias:
   - Windows: doble clic en `setup.bat` (o `.\setup.bat` en la terminal)
   - macOS/Linux: `bash setup.sh`
3. Ejecuta con **F5** o `flutter run`.

`flutter create .` no sobrescribe `lib/`, `pubspec.yaml` ni `test/`: solo añade `android/`, `ios/`, `web/`, etc.

## Estructura

```
lib/
├── main.dart                     # Entrada + tema (antes MainActivity)
├── theme/colores.dart            # Paleta GranadaFútbol y ThemeData oscuro
├── models/campo_futbol.dart      # data class CampoFutbol
├── data/campos.dart              # Enlaces de reserva + obtenerCampos()
├── screens/
│   ├── app_principal.dart        # Scaffold + NavigationBar (4 pestañas)
│   ├── pantalla_inicio.dart
│   ├── pantalla_campos.dart      # Menú de modalidades + submenú Fútbol Sala
│   ├── pantalla_lista_campos.dart
│   └── pantalla_seccion.dart     # Partidos / Perfil ("Próximamente")
└── widgets/
    ├── componentes.dart          # EtiquetaVerde, TituloPantalla, BotonVolver, TarjetaBase
    ├── tarjeta_modalidad.dart
    └── tarjeta_campo.dart        # Abre el enlace de reserva (url_launcher)
```

## Equivalencias Compose → Flutter

| Compose | Flutter |
|---|---|
| `rememberSaveable { mutableStateOf }` | `StatefulWidget` + `setState` |
| `Modifier.weight(1f)` | `Expanded` |
| `LazyColumn` + `items` | `ListView.separated` |
| `Intent(ACTION_VIEW, Uri)` | `launchUrl(..., LaunchMode.externalApplication)` |
| `NavigationBar` / `NavigationBarItem` | `NavigationBar` / `NavigationDestination` |
| `Card(onClick)` con borde | `TarjetaBase` (Ink + InkWell) |

Extra: el botón atrás de Android vuelve un nivel dentro de *Campos* en lugar de cerrar la app.
