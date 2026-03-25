# 🧪 DATOS DE PRUEBA - Casos de Uso

## 📋 TABLA DE PRUEBAS COMPLETA

| # | Producto | Base (cm) | Altura (cm) | Ancho (cm) | Área (m²) | Precio Calculado | Precio Final | Nota |
|---|----------|-----------|-------------|------------|-----------|------------------|--------------|------|
| 1 | Letrero LED | 100 | 150 | 20 | 1.50 | $22,500 | **$22,500** | ✅ Normal |
| 2 | Letrero LED | 200 | 180 | 25 | 3.60 | $54,000 | **$54,000** | ✅ Grande |
| 3 | Letrero LED | 10 | 10 | 5 | 0.01 | $150 | **$5,000** | ⚠️ Precio mínimo |
| 4 | Impresión Banner | 200 | 100 | - | 2.00 | $1,600 | **$1,600** | ✅ Sin ancho |
| 5 | Impresión Banner | 300 | 150 | - | 4.50 | $3,600 | **$3,600** | ✅ Grande |
| 6 | Impresión Banner | 50 | 50 | - | 0.25 | $200 | **$500** | ⚠️ Precio mínimo |
| 7 | Banner Iluminado | 120 | 180 | 15 | 2.16 | $7,560 | **$7,560** | ✅ Normal |
| 8 | Banner Iluminado | 80 | 100 | 10 | 0.80 | $2,800 | **$2,800** | ✅ Mediano |
| 9 | Banner Iluminado | 20 | 20 | 5 | 0.04 | $140 | **$2,000** | ⚠️ Precio mínimo |
| 10 | Triangular | 80 | 120 | 15 | 0.96 | $2,400 | **$2,400** | ✅ Normal |
| 11 | Triangular | 150 | 200 | 20 | 3.00 | $7,500 | **$7,500** | ✅ Grande |
| 12 | Triangular | 30 | 40 | 10 | 0.12 | $300 | **$1,500** | ⚠️ Precio mínimo |
| 13 | Solo Estructura | 150 | 200 | 10 | 3.00 | $3,600 | **$3,600** | ✅ Normal |
| 14 | Solo Estructura | 100 | 100 | 8 | 1.00 | $1,200 | **$1,200** | ✅ Pequeño |
| 15 | Solo Estructura | 20 | 20 | 5 | 0.04 | $48 | **$800** | ⚠️ Precio mínimo |

---

## 🎯 CASOS DE PRUEBA ESPECÍFICOS

### **CASO 1: Letrero LED Normal** ✅
```
Producto: Letrero LED
Base: 100 cm
Altura: 150 cm
Ancho: 20 cm

CÁLCULO:
- Área = (100 × 150) / 10000 = 1.5 m²
- Precio = 1.5 × $15,000 = $22,500
- Mínimo = $5,000 ✅ (no aplica)

RESULTADO: $22,500.00
VISTA 3D: Caja roja con puntos LED amarillos
```

---

### **CASO 2: Impresión Banner (SIN ANCHO)** ✅
```
Producto: Impresión Banner
Base: 200 cm
Altura: 100 cm
Ancho: [CAMPO NO VISIBLE]

CÁLCULO:
- Área = (200 × 100) / 10000 = 2.0 m²
- Precio = 2.0 × $800 = $1,600
- Mínimo = $500 ✅ (no aplica)

RESULTADO: $1,600.00
VISTA 3D: Rectángulo azul plano (usa Base como ancho)
IMPORTANTE: El campo "Ancho" NO debe aparecer
```

---

### **CASO 3: Precio Mínimo - Letrero LED** ⚠️
```
Producto: Letrero LED
Base: 10 cm
Altura: 10 cm
Ancho: 5 cm

CÁLCULO:
- Área = (10 × 10) / 10000 = 0.01 m²
- Precio = 0.01 × $15,000 = $150
- Mínimo = $5,000 ⚠️ (APLICA MÍNIMO)

RESULTADO: $5,000.00
NOTA: El precio mínimo se aplica automáticamente
```

---

### **CASO 4: Banner Iluminado Grande** ✅
```
Producto: Banner Iluminado
Base: 120 cm
Altura: 180 cm
Ancho: 15 cm

CÁLCULO:
- Área = (120 × 180) / 10000 = 2.16 m²
- Precio = 2.16 × $3,500 = $7,560
- Mínimo = $2,000 ✅ (no aplica)

RESULTADO: $7,560.00
VISTA 3D: Caja amarilla con efecto de luz radial
```

---

### **CASO 5: Triangular con Precio Justo** ✅
```
Producto: Triangular
Base: 80 cm
Altura: 120 cm
Ancho: 15 cm

CÁLCULO:
- Área = (80 × 120) / 10000 = 0.96 m²
- Precio = 0.96 × $2,500 = $2,400
- Mínimo = $1,500 ✅ (no aplica)

RESULTADO: $2,400.00
VISTA 3D: Prisma triangular morado vertical
```

---

### **CASO 6: Solo Estructura Pequeña** ✅
```
Producto: Solo Estructura
Base: 100 cm
Altura: 100 cm
Ancho: 8 cm

CÁLCULO:
- Área = (100 × 100) / 10000 = 1.0 m²
- Precio = 1.0 × $1,200 = $1,200
- Mínimo = $800 ✅ (no aplica)

RESULTADO: $1,200.00
VISTA 3D: Caja gris simple
```

---

### **CASO 7: Precio Mínimo - Impresión Banner** ⚠️
```
Producto: Impresión Banner
Base: 50 cm
Altura: 50 cm
Ancho: [NO VISIBLE]

CÁLCULO:
- Área = (50 × 50) / 10000 = 0.25 m²
- Precio = 0.25 × $800 = $200
- Mínimo = $500 ⚠️ (APLICA MÍNIMO)

RESULTADO: $500.00
```

---

### **CASO 8: Valores Extremos - Muy Grande** 🚀
```
Producto: Letrero LED
Base: 500 cm
Altura: 300 cm
Ancho: 30 cm

CÁLCULO:
- Área = (500 × 300) / 10000 = 15.0 m²
- Precio = 15.0 × $15,000 = $225,000
- Mínimo = $5,000 ✅ (no aplica)

RESULTADO: $225,000.00
VISTA 3D: Caja roja muy grande
```

---

### **CASO 9: Valores Extremos - Muy Pequeño** 🔬
```
Producto: Triangular
Base: 5 cm
Altura: 5 cm
Ancho: 2 cm

CÁLCULO:
- Área = (5 × 5) / 10000 = 0.0025 m²
- Precio = 0.0025 × $2,500 = $6.25
- Mínimo = $1,500 ⚠️ (APLICA MÍNIMO)

RESULTADO: $1,500.00
```

---

## 🧪 PRUEBAS DE VALIDACIÓN

### **PRUEBA 1: Campo Ancho Oculto en Banner**
```
PASOS:
1. Seleccionar "Impresión Banner"
2. Verificar que SOLO aparezcan:
   - Base (cm)
   - Altura (cm)
3. El campo "Ancho (cm)" NO debe estar visible

RESULTADO ESPERADO: ✅ Solo 2 campos visibles
```

---

### **PRUEBA 2: Campo Ancho Visible en Otros Productos**
```
PASOS:
1. Seleccionar "Letrero LED"
2. Verificar que aparezcan:
   - Base (cm)
   - Altura (cm)
   - Ancho (cm)
3. Repetir con: Banner Iluminado, Triangular, Solo Estructura

RESULTADO ESPERADO: ✅ 3 campos visibles en todos menos Banner
```

---

### **PRUEBA 3: Validación de Campos Vacíos**
```
PASOS:
1. Seleccionar cualquier producto
2. Dejar campos vacíos
3. Intentar calcular

RESULTADO ESPERADO: ✅ Botón "Calcular Precio" deshabilitado
```

---

### **PRUEBA 4: Vista 3D Aparece Automáticamente**
```
PASOS:
1. Seleccionar "Letrero LED"
2. Ingresar Base: 100
3. Ingresar Altura: 150
4. Ingresar Ancho: 20

RESULTADO ESPERADO: ✅ Vista 3D aparece automáticamente
                    ✅ Muestra "100 cm (base) × 150 cm (alto) × 20 cm (ancho)"
```

---

### **PRUEBA 5: Rotación 3D**
```
PASOS:
1. Ingresar valores para ver vista 3D
2. Arrastrar con dedo/mouse sobre el modelo

RESULTADO ESPERADO: ✅ Modelo rota en todas direcciones
                    ✅ Rotación suave y fluida
```

---

### **PRUEBA 6: Efectos Especiales LED**
```
PASOS:
1. Seleccionar "Letrero LED"
2. Ingresar valores
3. Observar vista 3D

RESULTADO ESPERADO: ✅ Puntos LED amarillos visibles
                    ✅ Efecto blur en los LEDs
                    ✅ Distribuidos en matriz 3×5
```

---

### **PRUEBA 7: Efecto de Luz en Banner Iluminado**
```
PASOS:
1. Seleccionar "Banner Iluminado"
2. Ingresar valores
3. Observar vista 3D

RESULTADO ESPERADO: ✅ Gradiente radial de luz blanca
                    ✅ Centro más brillante
                    ✅ Se ve el efecto de iluminación
```

---

### **PRUEBA 8: Geometría Triangular**
```
PASOS:
1. Seleccionar "Triangular"
2. Ingresar valores
3. Observar vista 3D
4. Rotar el modelo

RESULTADO ESPERADO: ✅ Prisma triangular (no pirámide)
                    ✅ 3 caras verticales visibles
                    ✅ 2 tapas triangulares (arriba/abajo)
```

---

### **PRUEBA 9: Cambio de Producto**
```
PASOS:
1. Seleccionar "Letrero LED"
2. Ingresar: Base 100, Altura 150, Ancho 20
3. Calcular precio
4. Cambiar a "Impresión Banner"

RESULTADO ESPERADO: ✅ Campo Ancho desaparece
                    ✅ Resultado se oculta
                    ✅ Vista 3D se actualiza (Banner plano)
```

---

### **PRUEBA 10: Botón Limpiar**
```
PASOS:
1. Ingresar valores en todos los campos
2. Calcular precio
3. Click en "Limpiar"

RESULTADO ESPERADO: ✅ Todos los campos vacíos
                    ✅ Vista 3D desaparece
                    ✅ Resultado se oculta
```

---

## 📊 TABLA DE PRECIOS DE REFERENCIA

Esta tabla debe aparecer siempre al final de la pantalla:

| Producto | Precio/m² | Color |
|----------|-----------|-------|
| Letrero LED | $15,000/m² | 🔴 |
| Impresión Banner | $800/m² | 🔵 |
| Banner Iluminado | $3,500/m² | 🟡 |
| Triangular | $2,500/m² | 🟣 |
| Solo Estructura | $1,200/m² | ⚪ |

---

## 🎨 VERIFICACIÓN VISUAL

### **Colores Correctos:**
```
✅ Letrero LED:         #EF4444 (Rojo)
✅ Impresión Banner:    #3B82F6 (Azul)
✅ Banner Iluminado:    #FBBF24 (Amarillo)
✅ Triangular:          #8B5CF6 (Morado)
✅ Solo Estructura:     #6B7280 (Gris)
```

### **Profundidades 3D:**
```
✅ Letrero LED:         15 cm
✅ Impresión Banner:    2 cm (muy delgado)
✅ Banner Iluminado:    8 cm
✅ Triangular:          10 cm (radio del prisma)
✅ Solo Estructura:     5 cm
```

---

## 🚀 PRUEBA DE INTEGRACIÓN COMPLETA

### **Escenario Real: Cliente Solicita Cotización**

**Solicitud del Cliente:**
> "Necesito un letrero LED de 2 metros de base por 1.5 metros de alto, 
> con 20 cm de profundidad. ¿Cuánto cuesta?"

**Prueba en la App:**
```
1. Abrir app
2. Seleccionar "Letrero LED" (ya está por defecto)
3. Base: 200 cm
4. Altura: 150 cm
5. Ancho: 20 cm
6. Ver vista previa 3D (rotar para mostrar al cliente)
7. Click "Calcular Precio"

RESULTADO:
- Área: 3.00 m²
- Precio: $45,000.00

PRESENTACIÓN AL CLIENTE:
"Su letrero LED de 2×1.5 metros tendría un costo de $45,000 pesos.
Puede ver aquí una previsualización 3D del producto."
[Rotar modelo para mostrar]
```

---

## 📱 PRUEBA EN DIFERENTES DISPOSITIVOS

### **Smartphone (Pantalla pequeña)**
```
PROBAR:
- ✅ Todos los elementos visibles sin scroll excesivo
- ✅ Vista 3D se ajusta al ancho de pantalla
- ✅ Botones son fáciles de presionar
- ✅ Texto legible
```

### **Tablet**
```
PROBAR:
- ✅ Mejor aprovechamiento del espacio
- ✅ Vista 3D más grande
- ✅ Todo proporcional
```

### **Desktop/Web**
```
PROBAR:
- ✅ Ancho máximo: 450px (centrado)
- ✅ Rotación con mouse funciona
- ✅ Responsive design
```

---

## ✅ CHECKLIST DE PRUEBAS

Antes de entregar/distribuir, verificar:

- [ ] ✅ Los 5 productos funcionan correctamente
- [ ] ✅ Impresión Banner NO muestra campo Ancho
- [ ] ✅ Otros 4 productos SÍ muestran campo Ancho
- [ ] ✅ Vista 3D aparece automáticamente
- [ ] ✅ Rotación 3D funciona con gestos
- [ ] ✅ LEDs visibles en Letrero LED
- [ ] ✅ Luz visible en Banner Iluminado
- [ ] ✅ Prisma triangular correcto
- [ ] ✅ Todos los cálculos correctos
- [ ] ✅ Precio mínimo se aplica
- [ ] ✅ Formato moneda MXN correcto
- [ ] ✅ Botón "Limpiar" funciona
- [ ] ✅ Validaciones funcionan
- [ ] ✅ Tabla de precios visible
- [ ] ✅ Sin errores en consola
- [ ] ✅ App fluida (60 FPS)

---

## 🎯 DATOS RÁPIDOS PARA DEMO

**Demo Rápida (1 minuto):**
```
1. Letrero LED: 100 × 150 × 20 → $22,500
2. Cambiar a Impresión Banner
3. Mostrar que Ancho desapareció
4. 200 × 100 → $1,600
5. Rotar modelo 3D
6. Mostrar tabla de precios
```

**Demo Completa (5 minutos):**
```
1. Letrero LED grande: 200 × 180 × 25 → $54,000
2. Rotar y mostrar LEDs
3. Impresión Banner: 300 × 150 → $3,600
4. Banner Iluminado: 120 × 180 × 15 → $7,560
5. Mostrar efecto de luz
6. Triangular: 80 × 120 × 15 → $2,400
7. Rotar para mostrar prisma
8. Precio mínimo: 10 × 10 × 5 LED → $5,000
9. Tabla de precios
10. Botón Limpiar
```

---

**¡Usa estos datos para probar exhaustivamente! 🧪**
