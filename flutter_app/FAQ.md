# ❓ Preguntas Frecuentes (FAQ)

## 📱 GENERAL

### **¿Qué es esta aplicación?**
Es un cotizador de productos publicitarios (letreros LED, banners, estructuras) con vista 3D interactiva que calcula precios automáticamente basándose en las medidas ingresadas.

### **¿En qué plataformas funciona?**
- ✅ Android (API 21+)
- ✅ iOS (con Mac)
- ✅ Web (Chrome, Safari, Firefox)
- ✅ Windows Desktop
- ✅ macOS Desktop
- ✅ Linux Desktop

### **¿Necesito internet para usarla?**
No, la app funciona completamente offline. No requiere conexión a internet.

---

## 🛠️ INSTALACIÓN

### **¿Cómo instalo Flutter?**
1. Visita: https://flutter.dev/docs/get-started/install
2. Descarga Flutter SDK para tu sistema operativo
3. Agrega Flutter al PATH
4. Ejecuta `flutter doctor` para verificar

### **¿Qué necesito para compilar para Android?**
- Android Studio
- Android SDK (API 21+)
- Java JDK 8+
- Un emulador o dispositivo físico

### **¿Cómo inicio un emulador de Android?**
```bash
# Ver emuladores disponibles
flutter emulators

# Iniciar uno
flutter emulators --launch <nombre-emulador>
```

### **¿Puedo usar VS Code en lugar de Android Studio?**
Sí, pero necesitas:
1. Instalar extensión "Flutter" en VS Code
2. Tener Android SDK instalado
3. Configurar el PATH correctamente

---

## 🎨 FUNCIONALIDAD

### **¿Por qué "Impresión Banner" no tiene campo Ancho?**
Es un banner plano (2D) que solo necesita Base y Altura. Los demás productos son 3D y requieren Ancho también.

### **¿Cómo roto el modelo 3D?**
- **Móvil/Tablet**: Arrastra con el dedo
- **Desktop/Web**: Arrastra con el mouse

### **¿Se puede cambiar el precio por m²?**
Sí, edita `lib/main.dart` línea ~20-55:
```dart
'Letrero LED': ProductConfig(
  precioPorM2: 15000.0, // <-- Cambia aquí
  precioMinimo: 5000.0,
  // ...
)
```

### **¿Cómo agrego un nuevo producto?**
1. Agrega la configuración en `_productos` (línea ~20)
2. Agrega al dropdown (línea ~300)
3. Opcionalmente, agrega lógica especial 3D en `Model3DPainter`

### **¿Puedo cambiar los colores?**
Sí, en la configuración de cada producto:
```dart
color: const Color(0xFFEF4444), // Formato: 0xAARRGGBB
```

---

## 🚀 EJECUCIÓN

### **¿Cómo ejecuto la app?**
```bash
flutter run
```

### **¿Cómo ejecuto en un dispositivo específico?**
```bash
# Ver dispositivos
flutter devices

# Ejecutar en uno específico
flutter run -d <device-id>
```

### **¿Por qué dice "No devices found"?**
- Verifica que el emulador esté corriendo
- O conecta un dispositivo físico con USB
- Activa "Depuración USB" en el dispositivo

### **¿Cómo ejecuto en modo release?**
```bash
flutter run --release
```
Esto optimiza el rendimiento (más rápido, menos debug info).

---

## 📦 BUILD/COMPILACIÓN

### **¿Cómo genero un APK?**
```bash
# Debug
flutter build apk --debug

# Release (optimizado)
flutter build apk --release

# Multiple arquitecturas separadas
flutter build apk --split-per-abi
```

### **¿Dónde está el APK generado?**
`build/app/outputs/flutter-apk/app-release.apk`

### **¿Cómo publico en Google Play Store?**
1. Genera App Bundle:
```bash
flutter build appbundle --release
```
2. Archivo en: `build/app/outputs/bundle/release/app-release.aab`
3. Sube a Google Play Console

### **¿Necesito firmar el APK?**
Para distribución pública (Play Store), sí:
1. Crea keystore
2. Configura `android/key.properties`
3. Modifica `android/app/build.gradle`
4. Build con `--release`

### **¿Cómo firmo el APK?**
```bash
# 1. Crear keystore
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload

# 2. Crear android/key.properties:
storePassword=tu_password
keyPassword=tu_password
keyAlias=upload
storeFile=/Users/tu-usuario/upload-keystore.jks

# 3. Build
flutter build apk --release
```

---

## 🐛 ERRORES COMUNES

### **"Gradle build failed"**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

### **"package:intl not found"**
```bash
flutter pub get
```

### **"Waiting for another flutter command to release the startup lock"**
```bash
# Eliminar archivo lock
rm -f ~/.flutter/pub-cache/.lock
```

### **"Error connecting to the service protocol"**
- Limpia: `flutter clean`
- Reinicia el emulador
- Verifica que no haya múltiples instancias corriendo

### **"App muy lenta en emulador"**
- Usa modo release: `flutter run --release`
- O prueba en dispositivo físico

### **"Android license status unknown"**
```bash
flutter doctor --android-licenses
```

---

## 💻 CÓDIGO

### **¿Dónde está el código principal?**
Todo en un solo archivo: `lib/main.dart` (~1200 líneas)

### **¿Puedo separar el código en múltiples archivos?**
Sí, recomendado para proyectos más grandes:
```
lib/
├── main.dart
├── screens/
│   └── cotizador_screen.dart
├── widgets/
│   ├── interactive_3d_view.dart
│   └── price_table.dart
├── models/
│   ├── product_config.dart
│   └── resultado_cotizacion.dart
└── painters/
    └── model_3d_painter.dart
```

### **¿Dónde está el código Java/Kotlin?**
`android/app/src/main/kotlin/com/publicitario/cotizador/MainActivity.kt`

### **¿Puedo agregar código Java nativo?**
Sí, usando Platform Channels:
```dart
// Dart
static const platform = MethodChannel('com.publicitario/native');
final result = await platform.invokeMethod('miMetodo');

// Kotlin
class MainActivity: FlutterActivity() {
  override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
    MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.publicitario/native")
      .setMethodCallHandler { call, result ->
        if (call.method == "miMetodo") {
          result.success("respuesta")
        }
      }
  }
}
```

---

## 📊 DATOS

### **¿Dónde se guardan las cotizaciones?**
Actualmente no se guardan. Solo se calculan en tiempo real.

### **¿Puedo guardar el historial?**
Sí, puedes implementar:
- `shared_preferences` (clave-valor simple)
- `sqflite` (SQLite local)
- `hive` (base de datos NoSQL)
- Firebase/Supabase (nube)

### **¿Cómo exporto a PDF?**
Usa el paquete `pdf`:
```bash
flutter pub add pdf
```
```dart
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
```

---

## 🎨 PERSONALIZACIÓN

### **¿Cómo cambio el nombre de la app?**
1. `pubspec.yaml`: `name: mi_nombre`
2. `android/app/src/main/AndroidManifest.xml`: `android:label="Mi Nombre"`

### **¿Cómo cambio el ícono?**
Usa `flutter_launcher_icons`:
```bash
flutter pub add flutter_launcher_icons
```
Configura en `pubspec.yaml` y ejecuta:
```bash
flutter pub run flutter_launcher_icons
```

### **¿Cómo agrego modo oscuro?**
En `main.dart`:
```dart
MaterialApp(
  theme: ThemeData.light(),
  darkTheme: ThemeData.dark(),
  themeMode: ThemeMode.system, // o .light o .dark
)
```

### **¿Cómo cambio los colores del gradiente?**
Línea ~106 en `main.dart`:
```dart
decoration: const BoxDecoration(
  gradient: LinearGradient(
    colors: [Color(0xFFEFF6FF), Color(0xFFE0E7FF)], // <-- Aquí
  ),
)
```

---

## 🌐 WEB

### **¿Cómo ejecuto en web?**
```bash
flutter run -d chrome
```

### **¿Cómo build para web?**
```bash
flutter build web --release
```
Archivos en: `build/web/`

### **¿Cómo depliego en web?**
1. Build: `flutter build web`
2. Sube contenido de `build/web/` a:
   - GitHub Pages
   - Netlify
   - Firebase Hosting
   - Vercel

---

## 📱 iOS

### **¿Puedo compilar para iOS en Windows?**
No, necesitas Mac con Xcode.

### **¿Cómo ejecuto en iOS?**
```bash
flutter run -d ios
```

### **¿Cómo build para iOS?**
```bash
flutter build ios --release
```

---

## ⚡ RENDIMIENTO

### **¿Por qué la vista 3D va lenta?**
- Usa modo release: `flutter run --release`
- Reduce complejidad del modelo 3D
- Optimiza `shouldRepaint` en `CustomPainter`

### **¿Cómo optimizo la app?**
```bash
# Build con optimizaciones
flutter build apk --release --obfuscate --split-debug-info=build/debug

# Analizar tamaño
flutter build apk --analyze-size
```

---

## 🔒 SEGURIDAD

### **¿La app es segura?**
Sí, no recopila datos del usuario, no requiere permisos especiales, y funciona offline.

### **¿Puedo agregar autenticación?**
Sí, usa:
- Firebase Auth
- Supabase Auth
- Auth0
- Custom backend

---

## 📞 SOPORTE

### **¿Dónde encuentro más ayuda?**
- Documentación Flutter: https://flutter.dev
- Stack Overflow: https://stackoverflow.com/questions/tagged/flutter
- Flutter Community: https://flutter.dev/community

### **¿Hay actualizaciones?**
Revisa el repositorio para nuevas versiones.

---

**¿Más preguntas?** Lee `README.md` o `INSTRUCCIONES.md`

**¡Éxito con tu proyecto! 🚀**
