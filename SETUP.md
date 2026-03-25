# 🎯 SETUP COMPLETO - PASO A PASO

## ✅ REQUISITOS PREVIOS

1. **Instalar Node.js**
   - Descarga desde: https://nodejs.org/
   - Versión recomendada: 18.x o superior
   - Verificar instalación:
     ```bash
     node --version
     npm --version
     ```

2. **Instalar Visual Studio Code**
   - Descarga desde: https://code.visualstudio.com/

3. **Instalar Git (Opcional)**
   - Descarga desde: https://git-scm.com/

---

## 📥 DESCARGAR EL PROYECTO

### Opción A: Descargar ZIP desde Figma Make
1. Descarga todos los archivos del proyecto
2. Extrae el ZIP en una carpeta
3. Abre la carpeta con Visual Studio Code

### Opción B: Clonar desde GitHub (si está en repo)
```bash
git clone [URL_DEL_REPOSITORIO]
cd cotizador-publicitario
code .
```

---

## 🔧 INSTALACIÓN

### 1. Abrir Terminal en VS Code
- Atajo: `Ctrl + Ñ` (Windows/Linux)
- O desde el menú: `Terminal > New Terminal`

### 2. Instalar Dependencias
```bash
npm install
```

**Espera 2-3 minutos** mientras se instalan todas las librerías.

Si ves errores, intenta:
```bash
npm install --legacy-peer-deps
```

### 3. Verificar Instalación
```bash
npm list
```

Deberías ver una lista de paquetes instalados.

---

## 🎮 EJECUTAR LOCALMENTE

### Iniciar servidor de desarrollo:
```bash
npm run dev
```

**Resultado esperado:**
```
VITE v6.3.5  ready in XXX ms

➜  Local:   http://localhost:5173/
➜  Network: use --host to expose
```

### Abrir en navegador:
1. Abre tu navegador
2. Ve a: **http://localhost:5173**
3. ¡Deberías ver tu aplicación funcionando!

### Para detener el servidor:
- Presiona `Ctrl + C` en la terminal

---

## 🏗️ COMPILAR PARA PRODUCCIÓN

### Crear build optimizado:
```bash
npm run build
```

Esto crea una carpeta `dist/` con archivos optimizados.

### Vista previa del build:
```bash
npm run preview
```

---

## 🌐 SUBIR A VERCEL

### Método 1: Vercel CLI (MÁS FÁCIL)

#### 1. Instalar Vercel CLI:
```bash
npm install -g vercel
```

#### 2. Login en Vercel:
```bash
vercel login
```

Se abrirá tu navegador para iniciar sesión.

#### 3. Desplegar (Primera vez):
```bash
vercel
```

**Responde las preguntas:**
- Set up and deploy? → **Y** (Yes)
- Which scope? → Selecciona tu cuenta
- Link to existing project? → **N** (No)
- What's your project's name? → **cotizador-publicitario**
- In which directory is your code located? → **./** (presiona Enter)
- Want to override settings? → **N** (No)

#### 4. Deploy a producción:
```bash
vercel --prod
```

**¡Listo!** Te dará una URL como:
```
https://cotizador-publicitario.vercel.app
```

---

### Método 2: GitHub + Vercel (AUTOMÁTICO)

#### 1. Crear repositorio en GitHub:
```bash
git init
git add .
git commit -m "Initial commit - Cotizador publicitario"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/cotizador-publicitario.git
git push -u origin main
```

#### 2. Conectar con Vercel:
1. Ve a https://vercel.com
2. Click en "New Project"
3. Import desde GitHub
4. Selecciona tu repositorio
5. Click "Deploy"

**Ventaja:** Cada vez que hagas `git push`, se actualiza automáticamente.

---

## 🔄 ACTUALIZACIONES FUTURAS

### Si haces cambios en el código:

#### Para desarrollo local:
```bash
npm run dev
```

#### Para actualizar en Vercel:
```bash
# Método CLI
vercel --prod

# O con GitHub
git add .
git commit -m "Descripción de cambios"
git push
```

---

## 🐛 SOLUCIÓN DE PROBLEMAS

### Error: "command not found: npm"
→ Node.js no está instalado o no está en el PATH
→ Reinstala Node.js desde https://nodejs.org/

### Error: "Cannot find module"
```bash
rm -rf node_modules package-lock.json
npm install
```

### Error: "Port 5173 is already in use"
```bash
npm run dev -- --port 3000
```

### Error: "EACCES: permission denied"
```bash
sudo npm install -g vercel
```

### La página está en blanco
1. Abre la consola del navegador (F12)
2. Verifica si hay errores
3. Revisa que todos los archivos estén en su lugar

### Cambios no se reflejan
1. Guarda todos los archivos (Ctrl + S)
2. Refresca el navegador (Ctrl + R)
3. Si no funciona, reinicia el servidor:
   - Detén con `Ctrl + C`
   - Inicia nuevamente con `npm run dev`

---

## 📱 PROBAR EN DISPOSITIVOS MÓVILES

### En la misma red WiFi:

1. Ejecuta con host:
```bash
npm run dev -- --host
```

2. Busca la IP de Network:
```
➜  Network: http://192.168.1.X:5173/
```

3. Abre esa URL en tu celular

---

## 🎨 PERSONALIZAR

### Cambiar precios:
Edita `src/app/components/QuoteCalculator.tsx` líneas 20-56

### Cambiar colores:
Edita `src/styles/theme.css`

### Agregar logo:
1. Coloca tu logo en `public/logo.png`
2. Edita `index.html` para incluirlo

---

## 📊 MONITOREO (DESPUÉS DEL DEPLOY)

### Ver estadísticas en Vercel:
1. Ve a https://vercel.com/dashboard
2. Selecciona tu proyecto
3. Verás:
   - Número de visitas
   - Países de origen
   - Velocidad de carga
   - Errores

---

## 🎉 ¡FELICIDADES!

Tu cotizador publicitario está funcionando.

**URLs importantes:**
- 🏠 Local: http://localhost:5173
- 🌐 Producción: [Tu URL de Vercel]
- 📊 Dashboard: https://vercel.com/dashboard

**Próximos pasos sugeridos:**
1. Personaliza los precios según tu negocio
2. Agrega tu logo y colores de marca
3. Comparte el link con tus clientes
4. Considera agregar exportación a PDF
