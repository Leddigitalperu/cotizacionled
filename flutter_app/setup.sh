#!/bin/bash

echo "=========================================="
echo "📱 COTIZADOR PUBLICITARIO - FLUTTER"
echo "=========================================="
echo ""

# Verificar Flutter
echo "🔍 Verificando instalación de Flutter..."
if ! command -v flutter &> /dev/null
then
    echo "❌ Flutter no está instalado"
    echo "Por favor instala Flutter desde: https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "✅ Flutter encontrado"
flutter --version
echo ""

# Limpiar proyecto
echo "🧹 Limpiando proyecto..."
flutter clean

# Instalar dependencias
echo "📦 Instalando dependencias..."
flutter pub get

# Verificar configuración
echo ""
echo "🔍 Verificando configuración del sistema..."
flutter doctor

echo ""
echo "=========================================="
echo "✅ PROYECTO CONFIGURADO CORRECTAMENTE"
echo "=========================================="
echo ""
echo "Para ejecutar la aplicación:"
echo ""
echo "1. Conecta un dispositivo Android o inicia un emulador"
echo "2. Ejecuta: flutter run"
echo ""
echo "Para ver dispositivos disponibles:"
echo "   flutter devices"
echo ""
echo "Para build de producción:"
echo "   flutter build apk --release"
echo ""
echo "¡Listo! 🚀"
