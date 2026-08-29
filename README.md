# Inventario del Colmado

App web para controlar productos, stock, ventas y contabilidad del colmado. Hecha con React + Supabase.

## 1. Crear el proyecto en Supabase (base de datos)

1. Entra a https://supabase.com y crea una cuenta gratis.
2. Crea un **New Project** (elige una contraseña de base de datos y guárdala).
3. Cuando el proyecto esté listo, ve a **SQL Editor > New query**.
4. Copia todo el contenido del archivo `supabase-schema.sql` (incluido en este proyecto) y dale **Run**. Esto crea las tablas de productos, ventas y stock.
5. Ve a **Project Settings > API**. Ahí vas a encontrar:
   - **Project URL**
   - **anon public key**

## 2. Configurar el proyecto localmente

1. Instala [Node.js](https://nodejs.org) si no lo tienes (versión 18 o más reciente).
2. Abre una terminal dentro de la carpeta del proyecto y corre:
   ```
   npm install
   ```
3. Copia el archivo `.env.example` y renómbralo a `.env`.
4. Pega ahí tu **Project URL** y **anon key** de Supabase:
   ```
   VITE_SUPABASE_URL=https://tu-proyecto.supabase.co
   VITE_SUPABASE_ANON_KEY=tu-anon-key-aqui
   ```
5. Corre la app en modo desarrollo:
   ```
   npm run dev
   ```
6. Abre el link que aparece (normalmente `http://localhost:5173`).

## 3. Publicar la app para usarla desde el celular

Cuando quieras acceder desde cualquier lugar (no solo tu computadora), puedes subirla gratis a **Vercel**:

1. Crea una cuenta en https://vercel.com (puedes entrar con GitHub).
2. Sube este proyecto a un repositorio de GitHub.
3. En Vercel, dale **Add New Project**, selecciona el repositorio.
4. En **Environment Variables**, agrega las mismas dos variables del `.env`.
5. Dale **Deploy**. Vercel te da un link (ej: `tu-colmado.vercel.app`) que funciona en cualquier celular o computadora con internet.

## Estructura del proyecto

```
src/
  lib/supabaseClient.js   → conexión a la base de datos
  components/NavBar.jsx   → barra de navegación
  pages/Dashboard.jsx     → resumen del día
  pages/Productos.jsx     → agregar/editar/eliminar productos
  pages/Stock.jsx         → ajustar cantidades en almacén
  pages/Ventas.jsx        → registrar ventas (descuenta stock solo)
  pages/Contabilidad.jsx  → ganancias y ventas del mes por producto
supabase-schema.sql       → tablas de la base de datos
```

## Cómo funciona cada módulo

- **Productos**: registras nombre, categoría, precio de inversión, precio al detalle, precio por docena, y el stock mínimo antes de avisar que se está agotando.
- **Stock**: sumas o restas unidades cuando llega mercancía o corriges un conteo. Se guarda la fecha de cada actualización.
- **Ventas**: eliges el producto y la cantidad vendida (al detalle o por docena) — el sistema resta el stock automáticamente y avisa si no hay suficiente.
- **Contabilidad**: junta todas las ventas del mes agrupadas por producto y calcula cuánto vendiste y cuánto ganaste (precio de venta menos costo de inversión), sin que tengas que calcular nada a mano.

## Próximos pasos sugeridos

- Agregar login para proteger el acceso (Supabase Auth).
- Exportar el reporte de contabilidad a PDF o Excel.
- Agregar código de barras para registrar ventas más rápido.
