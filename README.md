# 🧮 Cotizador Publicitario

Aplicación web para calcular presupuestos de productos publicitarios con vista previa 3D interactiva.

## ✨ Características

- 📊 **Cálculo automático de precios** por metro cuadrado
- 🎨 **Vista 3D interactiva** con rotación del producto
- 📱 **Diseño responsive** (móvil, tablet, desktop)
- 🏷️ **5 tipos de productos**:
  - Letrero LED
  - Impresión Banner
  - Banner Iluminado
  - Triangular
  - Solo Estructura
- 💰 **Precios mínimos** configurables
- 📋 **Tabla de referencia** de precios

## 🚀 Inicio Rápido

```bash
# Instalar dependencias
npm install

# Ejecutar en desarrollo
npm run dev

# Compilar para producción
npm run build
```

## 🌐 Deploy

### Vercel (Recomendado)

```bash
npm install -g vercel
vercel login
vercel --prod
```

O conecta tu repositorio de GitHub en https://vercel.com

## 📁 Estructura del Proyecto

```
cotizador-publicitario/
├── src/
│   ├── app/
│   │   ├── components/
│   │   │   ├── ui/           # Componentes de UI reutilizables
│   │   │   ├── QuoteCalculator.tsx
│   │   │   └── Isometric3DView.tsx
│   │   └── App.tsx
│   ├── styles/
│   │   ├── index.css
│   │   ├── tailwind.css
│   │   ├── theme.css
│   │   └── fonts.css
│   └── main.tsx
├── package.json
├── vite.config.ts
└── index.html
```

## 🎨 Personalización

### Cambiar precios

Edita `src/app/components/QuoteCalculator.tsx`:

```typescript
const PRODUCT_PRICES: Record<ProductType, PriceConfig> = {
  'led': {
    pricePerM2: 15000,  // Cambiar precio aquí
    minPrice: 5000,      // Cambiar precio mínimo
    // ...
  },
  // ...
}
```

### Agregar nuevo producto

1. Agrega el tipo en `ProductType`
2. Agrega la configuración en `PRODUCT_PRICES`
3. Agrega la opción en el `<Select>`

## 🛠️ Tecnologías

- **React 18** - Framework UI
- **TypeScript** - Tipado estático
- **Vite** - Build tool
- **Tailwind CSS** - Estilos
- **Lucide React** - Iconos
- **Radix UI** - Componentes accesibles

## 📄 Licencia

MIT

## 👨‍💻 Autor

Desarrollado con ❤️ para simplificar cotizaciones publicitarias
