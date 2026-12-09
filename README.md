# Mis Finanzas

App simple para llevar ingresos y egresos, mes a mes. Multiusuario: cada persona
entra con su email y ve solo sus movimientos, sincronizados entre todos sus dispositivos.
Instalable en el celu como app (PWA con ícono propio y pantalla completa).

- **Front:** un solo `index.html` estático (sin build).
- **Base de datos + login:** [Supabase](https://supabase.com) (Postgres + Auth).
- **Hosting:** [Vercel](https://vercel.com).

---

## Puesta en marcha (una sola vez)

### 1. Crear el proyecto en Supabase
1. Entrá a <https://supabase.com> y creá un proyecto (plan gratis alcanza).
2. Cuando esté listo, andá a **SQL Editor → New query**, pegá todo el contenido de
   [`supabase-schema.sql`](./supabase-schema.sql) y tocá **Run**. Eso crea la tabla
   `movimientos` con seguridad por fila (cada usuario ve solo lo suyo).
3. En **Authentication → Providers**, dejá habilitado **Email** (viene activado).

### 1b. Mandar el código en el mail (para entrar desde el celu)
La app instalada en el iPhone no puede recibir el link del mail (iOS lo abre en Safari).
Por eso se entra con un **código de 6 números**. Para que el mail lo traiga:
Supabase → **Authentication → Email Templates → Magic Link** y agregá en el cuerpo:

```html
<p>Tu código para entrar: <strong>{{ .Token }}</strong></p>
```

### 2. Configurar las claves
En **Project Settings → API** copiá:
- **Project URL** → `SUPABASE_URL`
- la clave **pública** (`anon` / `publishable`) → `SUPABASE_ANON_KEY`

Pegalas en [`config.js`](./config.js). Son claves **públicas**: no hay problema en
que queden en el repo, la seguridad la da RLS en la base.

### 3. Desplegar en Vercel
1. En <https://vercel.com> → **Add New → Project** → importá este repo de GitHub.
2. Framework preset: **Other** (es un sitio estático, no hace falta build).
3. **Deploy**. Vercel te da una URL tipo `https://mis-finanzas.vercel.app`.

### 4. Permitir el login en tu dominio
En Supabase → **Authentication → URL Configuration**:
- **Site URL:** la URL de Vercel (ej. `https://mis-finanzas.vercel.app`).
- **Redirect URLs:** agregá esa misma URL.

Listo. Abrís la URL, ponés tu email, te llega un link, entrás y empezás a cargar.

---

## Instalar en el celular
- **iPhone (Safari):** Compartir → *Agregar a inicio*.
- **Android (Chrome):** menú ⋮ → *Agregar a la pantalla principal*.

## Archivos
| Archivo | Qué es |
|---|---|
| `index.html` | La app completa |
| `config.js` | Tus claves de Supabase |
| `supabase-schema.sql` | Tabla + reglas de seguridad |
| `manifest.webmanifest`, `icon-*.png`, `apple-touch-icon.png` | PWA / íconos |
