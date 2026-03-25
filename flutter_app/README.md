# 📱 Cotizador Publicitario - Flutter/Dart + Java/Kotlin

Aplicación móvil multiplataforma para calcular presupuestos de productos publicitarios con **vista 3D interactiva en tiempo real**.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![Kotlin](https://img.shields.io/badge/Kotlin-1.8+-7F52FF?logo=kotlin)
![Android](https://img.shields.io/badge/Android-21+-3DDC84?logo=android)

---

## 🎯 Características

### ✅ **5 Productos Publicitarios**
- 🔴 **Letrero LED** (Base + Altura + Ancho) - Con efectos LED
- 🔵 **Impresión Banner** (Base + Altura) - Sin campo Ancho
- 🟡 **Banner Iluminado** (Base + Altura + Ancho) - Con efecto de luz
- 🟣 **Triangular** (Base + Altura + Ancho) - Prisma triangular 3D
- ⚪ **Solo Estructura** (Base + Altura + Ancho)

### 🎨 **Vista 3D Interactiva**
- ✅ Rotación 360° con gestos táctiles
- ✅ Actualización en tiempo real al cambiar valores
- ✅ Colores diferentes por producto
- ✅ Efectos especiales (LEDs, iluminación)
- ✅ Geometría correcta para cada tipo

### 💰 **Cálculo Automático**
- ✅ Precio por metro cuadrado (m²)
- ✅ Precio mínimo por producto
- ✅ Validación de campos según producto
- ✅ Formato de moneda MXN

### 📊 **Tabla de Referencia**
- ✅ Precios de todos los productos
- ✅ Colores indicadores

---

## 🚀 Instalación Rápida

### **Linux/Mac:**
```bash
chmod +x setup.sh
./setup.sh
flutter run
```

### **Windows:**
```cmd
setup.bat
flutter run
```

### **Manual:**
```bash
flutter pub get
flutter run
```

---

## 📁 Estructura del Proyecto

```
flutter_app/
├── lib/
│   └── main.dart                      # 🎯 Código principal (1200+ líneas)
│       ├── CotizadorApp              # App principal
│       ├── CotizadorScreen           # Pantalla principal
│       ├── Interactive3DView          # Vista 3D con gestos
│       ├── Model3DPainter            # Renderizado 3D
│       ├── ProductConfig             # Configuración de productos
│       └── ResultadoCotizacion       # Modelo de resultado
│
├── android/
│   ├── app/
│   │   ├── build.gradle              # ⚙️ Configuración Gradle (Java)
│   │   └── src/main/
│   │       ├── AndroidManifest.xml   # 📋 Manifiesto Android
│   │       └── kotlin/com/publicitario/cotizador/
│   │           └── MainActivity.kt    # 📱 Actividad Kotlin
│   └── build.gradle                   # Configuración del proyecto
│
├── pubspec.yaml                       # 📦 Dependencias
├── INSTRUCCIONES.md                   # 📖 Guía completa
├── README.md                          # 📄 Este archivo
├── setup.sh                           # 🔧 Script Linux/Mac
└── setup.bat                          # 🔧 Script Windows
```

---

## 🛠️ Tecnologías Utilizadas

### **Frontend (Dart/Flutter)**
- `Flutter 3.0+` - Framework UI multiplataforma
- `dart:math` - Cálculos matemáticos 3D
- `dart:ui` - Renderizado avanzado
- `intl` - Formato de números/moneda

### **Backend Nativo (Android)**
- `Kotlin` - Lenguaje principal Android
- `FlutterActivity` - Integración Flutter-Android
- `Gradle` - Sistema de build

### **Renderizado 3D**
- `CustomPainter` - Pintura personalizada
- `GestureDetector` - Detección de gestos
- Proyección isométrica con rotación 3D
- Transformaciones matriciales

---

## 📐 Lógica de Negocio

### **Cálculo de Precio**
```dart
// Área en metros cuadrados
areaM2 = (base * altura) / 10000.0

// Precio calculado
precio = areaM2 * precioPorM2

// Aplicar precio mínimo
if (precio < precioMinimo) {
  precio = precioMinimo
}
```

### **Validación por Producto**
```dart
// Impresión Banner: Solo base y altura
if (producto == 'Impresión Banner') {
  validar(base, altura)
} else {
  validar(base, altura, ancho)
}
```

### **Proyección 3D**
```dart
// Rotación en Y
rotatedX = x * cos(angleY) - z * sin(angleY)
rotatedZ = x * sin(angleY) + z * cos(angleY)

// Rotación en X
rotatedY = y * cos(angleX) - rotatedZ * sin(angleX)

// Proyección isométrica
isoX = rotatedX
isoY = rotatedY - rotatedZ * 0.5
```

---

## 🔧 Configuración de Android (Java/Kotlin)

### **build.gradle** (`android/app/build.gradle`)
```gradle
android {
    compileSdk 34
    minSdk 21
    targetSdk 34
    
    defaultConfig {
        applicationId "com.publicitario.cotizador"
    }
}
```

### **MainActivity.kt**
```kotlin
package com.publicitario.cotizador

import io.flutter.embedding.android.FlutterActivity

class MainActivity: FlutterActivity() {
    // Flutter maneja toda la UI
    // Puedes agregar código nativo aquí si es necesario
}
```

---

## 📱 Ejecutar en Dispositivos

### **Android (Emulador)**
```bash
# Listar emuladores
flutter emulators

# Iniciar emulador
flutter emulators --launch Pixel_5_API_33

# Ejecutar app
flutter run
```

### **Android (Dispositivo físico)**
```bash
# 1. Activar "Depuración USB" en el teléfono
# 2. Conectar cable USB
# 3. Verificar conexión
flutter devices

# 4. Ejecutar
flutter run
```

### **iOS (Solo Mac)**
```bash
flutter run -d ios
```

### **Web**
```bash
flutter run -d chrome
```

---

## 📦 Build para Producción

### **Android APK (Debug)**
```bash
flutter build apk --debug
# Ubicación: build/app/outputs/flutter-apk/app-debug.apk
```

### **Android APK (Release)**
```bash
flutter build apk --release --split-per-abi
# Ubicación: build/app/outputs/flutter-apk/
#   - app-armeabi-v7a-release.apk (32-bit ARM)
#   - app-arm64-v8a-release.apk (64-bit ARM)
#   - app-x86_64-release.apk (64-bit x86)
```

### **Android App Bundle (Play Store)**
```bash
flutter build appbundle --release
# Ubicación: build/app/outputs/bundle/release/app-release.aab
```

### **Firmar APK para Play Store**
```bash
# 1. Crear keystore
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload

# 2. Configurar android/key.properties
# 3. Modificar android/app/build.gradle
# 4. Build
flutter build appbundle --release
```

---

## 🎨 Personalización

### **Cambiar Colores de Productos**
```dart
// En lib/main.dart, línea ~50
'Letrero LED': ProductConfig(
  color: const Color(0xFFEF4444), // Rojo
  // ...
)
```

### **Cambiar Precios**
```dart
'Letrero LED': ProductConfig(
  precioPorM2: 15000.0,    // Precio por m²
  precioMinimo: 5000.0,    // Precio mínimo
  // ...
)
```

### **Agregar Nuevo Producto**
```dart
// 1. Agregar a _productos
'Mi Producto': ProductConfig(
  nombre: 'Mi Producto',
  precioPorM2: 2000.0,
  precioMinimo: 1000.0,
  color: const Color(0xFF00FF00),
  profundidad: 8.0,
)

// 2. Agregar al DropdownButton (línea ~300)
DropdownMenuItem(value: 'Mi Producto', child: Text('Mi Producto'))
```

---

## 🐛 Solución de Problemas

### **Error: "No devices found"**
```bash
# Android
flutter emulators --launch <emulator-id>

# iOS (Mac)
open -a Simulator
```

### **Error: "Gradle build failed"**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

### **Error: "intl not found"**
```bash
flutter pub get
```

### **App muy lenta**
```bash
# Usar modo Release
flutter run --release
```

---

## 📊 Precios Configurados

| Producto | Precio/m² | Precio Mínimo | Color |
|----------|-----------|---------------|-------|
| Letrero LED | $15,000 | $5,000 | 🔴 Rojo |
| Impresión Banner | $800 | $500 | 🔵 Azul |
| Banner Iluminado | $3,500 | $2,000 | 🟡 Amarillo |
| Triangular | $2,500 | $1,500 | 🟣 Morado |
| Solo Estructura | $1,200 | $800 | ⚪ Gris |

---

## 📸 Screenshots

```
[Pantalla Principal]
┌─────────────────────┐
│  🧮 Cotizador      │
│                     │
│ ┌─────────────────┐│
│ │   Vista 3D      ││
│ │   [Rotación]    ││
│ └─────────────────┘│
│                     │
│ Tipo: [Dropdown]    │
│ Base: [____] cm     │
│ Altura: [____] cm   │
│ Ancho: [____] cm    │
│                     │
│ [Calcular] [Limpiar]│
│                     │
│ Resultado:          │
│ Precio: $15,000.00  │
└─────────────────────┘
```

---

## 🤝 Contribuciones

¡Las contribuciones son bienvenidas!

1. Fork el proyecto
2. Crea una rama (`git checkout -b feature/nueva-funcionalidad`)
3. Commit tus cambios (`git commit -m 'Agregar nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/nueva-funcionalidad`)
5. Abre un Pull Request

---

## 📄 Licencia

MIT License - Uso libre

---

## 📞 Soporte

**¿Problemas?**
1. Lee `INSTRUCCIONES.md`
2. Ejecuta `flutter doctor`
3. Verifica que el emulador esté corriendo
4. Prueba `flutter clean && flutter pub get`

**¿Preguntas?**
- Revisa la documentación de Flutter: https://flutter.dev
- Guía de Android: https://developer.android.com

---

## 🎯 Roadmap

- [ ] Exportar cotización a PDF
- [ ] Guardar historial de cotizaciones
- [ ] Modo oscuro
- [ ] Múltiples idiomas
- [ ] Compartir cotización por WhatsApp
- [ ] Base de datos local (SQLite)
- [ ] Sincronización con la nube

---

**Desarrollado con ❤️ usando Flutter, Dart, Kotlin y Java**

**¡Listo para usar! 🚀**
