# ⚡ INICIO RÁPIDO - 5 Minutos

## 🎯 Lo que necesitas:
- Flutter instalado
- Android Studio con emulador (o dispositivo físico)

---

## 🚀 PASOS (Copy-Paste):

### **1. Abrir terminal en esta carpeta:**
```bash
cd flutter_app
```

### **2. Instalar dependencias:**
```bash
flutter pub get
```

### **3. Ver dispositivos disponibles:**
```bash
flutter devices
```

### **4. Si no hay dispositivos, iniciar emulador:**
```bash
# Ver emuladores disponibles
flutter emulators

# Iniciar un emulador (ejemplo)
flutter emulators --launch Pixel_5_API_33
```

### **5. Ejecutar la app:**
```bash
flutter run
```

### **6. Listo! ✅**

---

## 🎮 PROBANDO LA APP

### **Letrero LED:**
1. Selecciona "Letrero LED"
2. Base: `100` cm
3. Altura: `150` cm  
4. Ancho: `20` cm
5. Click "Calcular Precio"
6. 🎨 Verás el modelo 3D con LEDs
7. 💰 Precio calculado

### **Impresión Banner:**
1. Selecciona "Impresión Banner"
2. Base: `200` cm
3. Altura: `100` cm
4. ⚠️ Campo "Ancho" NO aparece (correcto!)
5. Click "Calcular Precio"
6. 🎨 Verás el banner plano en 3D

### **Triangular:**
1. Selecciona "Triangular"
2. Base: `80` cm
3. Altura: `120` cm
4. Ancho: `15` cm
5. 🎨 Verás prisma triangular 3D

---

## 🖱️ INTERACCIÓN 3D

- **Arrastra con el dedo/mouse** → Rotar modelo 360°
- **Cambia valores** → Vista se actualiza en tiempo real
- **Colores diferentes** → Cada producto tiene su color

---

## 📱 BUILD APK (Para instalar en Android)

```bash
# APK Release (optimizado)
flutter build apk --release

# Encontrar APK en:
# build/app/outputs/flutter-apk/app-release.apk
```

### **Instalar APK:**
```bash
# Conecta tu teléfono Android con USB
# Activa "Depuración USB" en el teléfono
# Ejecuta:
flutter install
```

---

## ❌ SI HAY ERRORES:

### **"Flutter not found"**
```bash
# Instala Flutter:
# https://flutter.dev/docs/get-started/install
```

### **"No devices found"**
```bash
# Opción 1: Iniciar emulador Android Studio
# Opción 2: Conectar dispositivo físico con USB
```

### **"Gradle build failed"**
```bash
flutter clean
flutter pub get
flutter run
```

### **"package:intl not found"**
```bash
flutter pub get
```

---

## 📊 DATOS DE PRUEBA

| Producto | Base | Altura | Ancho | Resultado |
|----------|------|--------|-------|-----------|
| Letrero LED | 100 | 150 | 20 | $22,500 |
| Impresión Banner | 200 | 100 | - | $1,600 |
| Banner Iluminado | 120 | 180 | 15 | $7,560 |
| Triangular | 80 | 120 | 15 | $2,400 |
| Solo Estructura | 150 | 200 | 10 | $3,600 |

---

## 🎯 VERIFICACIÓN

Si todo funciona correctamente, deberías ver:

✅ Pantalla con título "Cotizador Publicitario"  
✅ Dropdown con 5 productos  
✅ Campos de entrada (Base, Altura, Ancho)  
✅ Vista 3D que rota con el dedo  
✅ Botones "Calcular Precio" y "Limpiar"  
✅ Resultado con precio en formato MXN  
✅ Tabla de precios de referencia  

---

## 🎉 ¡YA ESTÁ!

**La app está funcionando.**

Ahora puedes:
- Probar todos los productos
- Rotar los modelos 3D
- Calcular precios
- Generar APK para distribución

---

**¿Dudas?** Lee `README.md` o `INSTRUCCIONES.md`

**¡Éxito! 🚀**
