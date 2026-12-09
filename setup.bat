@echo off
REM Genera las carpetas de plataforma (android, ios, web...) y descarga dependencias.
REM Ejecutar UNA sola vez, desde esta carpeta, con Flutter instalado.
cd /d "%~dp0"
call flutter create --org com.example --project-name granada_futbol --platforms android,ios,web,windows .
call flutter pub get
echo.
echo Listo. Ya puedes ejecutar:  flutter run
pause
