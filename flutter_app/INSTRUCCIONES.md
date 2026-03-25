# 📱 Cotizador Publicitario - Flutter/Dart + Java/Kotlin

## 🚀 INSTALACIÓN Y EJECUCIÓN

### **1. Prerrequisitos**

Asegúrate de tener instalado:
- ✅ Flutter SDK (versión 3.0+)
- ✅ Android Studio con SDK de Android
- ✅ Java JDK 8+
- ✅ VS Code o Android Studio como IDE

### **2. Verificar instalación de Flutter**

```bash
flutter doctor
```

Debes ver:
```
✓ Flutter (Channel stable, 3.x.x)
✓ Android toolchain - develop for Android devices
✓ Android Studio
```

---

## 📁 ESTRUCTURA DEL PROYECTO

```
flutter_app/
├── lib/
│   └── main.dart                  # Código principal de la app
├── android/
│   ├── app/
│   │   ├── build.gradle          # Configuración Gradle (Java/Kotlin)
│   │   └── src/main/
│   │       ├── AndroidManifest.xml
│   │       └── kotlin/com/publicitario/cotizador/
│   │           └── MainActivity.kt  # Actividad principal (Kotlin)
└── pubspec.yaml                   # Dependencias del proyecto
```

---

## 🔧 CREAR EL PROYECTO

### **Opción A: Desde cero**

```bash
# 1. Crear proyecto
flutter create cotizador_publicitario
cd cotizador_publicitario

# 2. Reemplazar archivos
# - Copia pubspec.yaml al proyecto
# - Copia lib/main.dart al proyecto
# - Copia android/app/build.gradle al proyecto
# - Copia android/app/src/main/AndroidManifest.xml al proyecto
# - Copia android/app/src/main/kotlin/com/publicitario/cotizador/MainActivity.kt

# 3. Instalar dependencias
flutter pub get
```

### **Opción B: Usar la carpeta proporcionada**

```bash
# Si ya tienes la carpeta flutter_app/
cd flutter_app

# Instalar dependencias
flutter pub get
```

---

## ▶️ EJECUTAR LA APLICACIÓN

### **En Android (Emulador o Dispositivo físico)**

```bash
# 1. Listar dispositivos disponibles
flutter devices

# 2. Ejecutar en Android
flutter run

# O especificar dispositivo
flutter run -d <device-id>
```

### **En iOS (Solo Mac)**

```bash
flutter run -d ios
```

### **En Web**

```bash
flutter run -d chrome
```

### **En Windows/Mac/Linux Desktop**

```bash
flutter run -d windows
flutter run -d macos
flutter run -d linux
```

---

## 📦 BUILD PARA PRODUCCIÓN

### **Android APK**

```bash
# Debug APK
flutter build apk --debug

# Release APK (optimizado)
flutter build apk --release

# El APK estará en: build/app/outputs/flutter-apk/app-release.apk
```

### **Android App Bundle (Para Play Store)**

```bash
flutter build appbundle --release

# El bundle estará en: build/app/outputs/bundle/release/app-release.aab
```

### **iOS**

```bash
flutter build ios --release
```

---

## 🔍 CÓDIGO KOTLIN/JAVA

La aplicación usa **Kotlin** para la parte nativa de Android.

### **MainActivity.kt** (Ubicación: `/android/app/src/main/kotlin/com/publicitario/cotizador/MainActivity.kt`)

```kotlin
package com.publicitario.cotizador

import io.flutter.embedding.android.FlutterActivity

class MainActivity: FlutterActivity() {
    // Esta es la actividad principal que ejecuta Flutter
    // Flutter maneja toda la UI, pero puedes agregar código nativo aquí
}
```

Si necesitas agregar funcionalidad nativa de Android, puedes hacerlo aquí.

---

## 🎨 CARACTERÍSTICAS DE LA APP

### ✅ **Campos por producto:**

| Producto | Base | Altura | Ancho | Vista 3D |
|----------|------|--------|-------|----------|
| Letrero LED | ✅ | ✅ | ✅ | ✅ Con LEDs |
| **Impresión Banner** | ✅ | ✅ | ❌ | ✅ Plano |
| Banner Iluminado | ✅ | ✅ | ✅ | ✅ Con luz |
| Triangular | ✅ | ✅ | ✅ | ✅ Prisma triangular |
| Solo Estructura | ✅ | ✅ | ✅ | ✅ |

### ✅ **Vista 3D Interactiva:**
- 🖱️ Arrastra con el dedo para rotar
- 🎨 Colores diferentes por producto
- 💡 Efectos especiales (LEDs, iluminación)
- 📐 Geometría correcta 3D

### ✅ **Cálculo de precios:**
- Fórmula: `(Base × Altura) / 10000 = m²`
- Precio: `m² × Precio por m²`
- Respeta precio mínimo

---

## 🛠️ SOLUCIÓN DE PROBLEMAS

### **Error: "No devices found"**

```bash
# Iniciar emulador de Android Studio
flutter emulators
flutter emulators --launch <emulator-id>

# O conectar dispositivo físico y activar "Depuración USB"
```

### **Error: "Gradle build failed"**

```bash
# Limpiar y reconstruir
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

### **Error: "package:intl not found"**

```bash
flutter pub get
```

### **Actualizar Flutter**

```bash
flutter upgrade
```

---

## 📱 PERMISOS DE ANDROID

La app NO requiere permisos especiales (Internet, Cámara, etc.)

Si necesitas agregar permisos, edita `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.CAMERA"/>
```

---

## 🎯 PRÓXIMOS PASOS

1. ✅ **Ejecutar**: `flutter run`
2. ✅ **Probar**: Ingresar valores y ver vista 3D
3. ✅ **Build**: `flutter build apk --release`
4. ✅ **Instalar APK** en dispositivo Android

---

## 📞 SOPORTE

Si tienes problemas:

1. Verifica `flutter doctor`
2. Revisa que Android SDK esté instalado
3. Asegúrate de tener un dispositivo/emulador conectado
4. Ejecuta `flutter clean && flutter pub get`

---

## 📄 LICENCIA

MIT License - Uso libre

---

**¡Listo para usar! 🚀**
