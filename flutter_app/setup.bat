@echo off
echo ==========================================
echo 📱 COTIZADOR PUBLICITARIO - FLUTTER
echo ==========================================
echo.

REM Verificar Flutter
echo 🔍 Verificando instalación de Flutter...
where flutter >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Flutter no está instalado
    echo Por favor instala Flutter desde: https://flutter.dev/docs/get-started/install
    pause
    exit /b 1
)

echo ✅ Flutter encontrado
flutter --version
echo.

REM Limpiar proyecto
echo 🧹 Limpiando proyecto...
flutter clean

REM Instalar dependencias
echo 📦 Instalando dependencias...
flutter pub get

REM Verificar configuración
echo.
echo 🔍 Verificando configuración del sistema...
flutter doctor

echo.
echo ==========================================
echo ✅ PROYECTO CONFIGURADO CORRECTAMENTE
echo ==========================================
echo.
echo Para ejecutar la aplicación:
echo.
echo 1. Conecta un dispositivo Android o inicia un emulador
echo 2. Ejecuta: flutter run
echo.
echo Para ver dispositivos disponibles:
echo    flutter devices
echo.
echo Para build de producción:
echo    flutter build apk --release
echo.
echo ¡Listo! 🚀
echo.
pause
