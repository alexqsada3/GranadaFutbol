#!/usr/bin/env bash
# Genera las carpetas de plataforma (android, ios, web...) y descarga dependencias.
# Ejecutar UNA sola vez, desde esta carpeta, con Flutter instalado.
set -e
cd "$(dirname "$0")"
flutter create --org com.example --project-name granada_futbol --platforms android,ios,web,macos,linux .
flutter pub get
echo "Listo. Ya puedes ejecutar: flutter run"
