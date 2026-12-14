# Everplan — Sistema Integrado de Activos TI y Mesa de Ayuda

Proyecto formativo **SENA ADSO (3336146)**. Sistema unificado para Web y Android (Capacitor) construido con **Node.js 26 + Express 5**, **MySQL 8.4**, **React 19 + Bootstrap 5** y **Docker Compose**.

---

## Estructura del repositorio

```text
everplan/
├── database/    # schema.sql, seed.sql y modelo.mwb
├── backend/     # API REST (Express 5 + mysql2/promise + JWT + bcryptjs)
├── frontend/    # SPA React (Vite) + proyecto nativo android/ (Capacitor)
├── docs/        # Colección Postman y manuales
└── compose.yaml # Orquestación de db, backend y frontend
```

---

## Arranque rápido (primera vez)

> Guarda siempre el proyecto en `C:\dev\everplan` (no en Escritorio ni OneDrive).

```powershell
git clone -b dev <URL_DEL_REPOSITORIO> everplan
cd everplan
copy .env.example .env
docker compose up --watch
```

En otra terminal (solo la primera vez o tras reiniciar la BD), crea el usuario `ADMIN` inicial:

```powershell
docker compose exec backend node src/config/seed.js
```

| Servicio | URL / Puerto |
|---|---|
| Frontend Web (React) | `http://localhost:5173` |
| Backend API (Express) | `http://localhost:3000/api/health` |
| MySQL 8.4 | `localhost:3306` (`everplan` / `everplan_app`) |

---

## Reglas de oro del repositorio (Git y GitHub)

Para evitar perder código o dañar el trabajo de los compañeros, **todos los integrantes debemos cumplir estas 5 reglas**:

1. **Prohibido hacer `push` directo a `main`:**
   `main` solo contiene versiones estables probadas. Todo entra desde `dev` mediante Pull Request.
2. **No programes directo en `dev`:**
   `dev` es la rama donde integramos el trabajo del equipo. Cada tarea nueva se hace en su propia rama (`feat/...` o `fix/...`).
3. **Haz `pull` antes de empezar cada tarea:**
   Siempre descarga los últimos cambios de `dev` antes de crear tu rama o abrir un Pull Request.
4. **No subas archivos privados ni pesados:**
   `.env`, `frontend/.env`, `node_modules/` y `dist/` están bloqueados en `.gitignore`. **Nunca** fuerces su subida. Si agregas una variable nueva en `.env`, agrega su nombre de ejemplo en `.env.example`.
5. **Prueba que todo arranque antes de hacer `push`:**
   Verifica que `docker compose up --watch` no muestre errores en consola antes de subir tus cambios.

---

## Flujo diario de trabajo (paso a paso)

### 1. Antes de empezar a programar (actualizar y crear tu rama)
```powershell
git checkout dev
git pull origin dev
git checkout -b feat/nombre-corto-tarea
```
*(Ejemplo de nombres de rama: `feat/login-jwt`, `feat/crud-activos`, `fix/validacion-ticket`)*.

### 2. Guardar cambios y subir tu rama (`commit` + `push`)
Verifica siempre qué archivos tocaste antes de subirlos:

```powershell
git status
git add .
git commit -m "feat(modulo): descripción corta de lo que hiciste"
git push -u origin feat/nombre-corto-tarea
```

**Formato recomendado para mensajes de `commit`:**
- `feat(auth): agregar endpoint de login con JWT` *(nueva funcionalidad)*
- `fix(tickets): corregir cambio de estado a cerrado` *(corrección de error)*
- `docs(readme): actualizar guía de instalación` *(documentación)*
- `chore(docker): ajustar variables en compose.yaml` *(configuración/mantenimiento)*

### 3. Unir tu trabajo a `dev` (Pull Request en GitHub)
1. Entra al repositorio en GitHub y haz clic en **"Compare & pull request"**.
2. Verifica que la flecha diga: **`base: dev` ← `compare: feat/tu-rama`** *(¡asegúrate de que `base` sea `dev` y NO `main`!)*.
3. Escribe brevemente qué hiciste y solicita revisión a un compañero.
4. Una vez aprobado y hecho el **Merge**, vuelve a tu terminal:
   ```powershell
   git checkout dev
   git pull origin dev
   git branch -d feat/nombre-corto-tarea
   ```

---

## Qué hacer después de un `git pull`

Cuando descargues cambios nuevos de `dev`, ten en cuenta lo siguiente:

- **Si alguien modificó código en `backend/src` o `frontend/src`:**
  No haces nada; `docker compose up --watch` lo recarga solo.
- **Si alguien instaló una librería nueva (`package.json`):**
  Si tienes `docker compose up --watch` abierto, reconstruye el contenedor automáticamente. Si estaba apagado, ejecuta `docker compose up --build --watch`.
- **Si alguien cambió `database/schema.sql` o `database/seed.sql`:**
  MySQL no aplica cambios SQL automáticamente sobre datos viejos. Reinicia la base limpia así:
  ```powershell
  docker compose down -v
  docker compose up --watch
  ```
  Y en otra terminal vuelve a crear el admin:
  ```powershell
  docker compose exec backend node src/config/seed.js
  ```

---

## Auxilio rápido en Git (errores comunes)

- **Empecé a programar por error en `dev` y no he hecho commit:**
  Solo crea la rama nueva desde ahí mismo y tus cambios viajarán contigo:
  ```powershell
  git checkout -b feat/mi-tarea
  ```
- **Me equivoqué en el mensaje del último commit (antes de hacer `push`):**
  ```powershell
  git commit --amend -m "feat(modulo): mensaje correcto"
  ```
- **Hice `git pull` y salió conflicto (`CONFLICT`) en un archivo:**
  1. Abre el archivo en VS Code: verás marcadas las líneas tuyas (`Current Change`) y las del compañero (`Incoming Change`).
  2. Elige qué código debe quedar (o combina ambos), guarda el archivo y ejecuta:
     ```powershell
     git add .
     git commit -m "chore: resolver conflicto con dev"
     ```