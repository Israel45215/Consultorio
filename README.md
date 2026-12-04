<<<<<<< HEAD
| PDF | ReportLab | |
| Servidor | waitress | Corre en Windows (la demo) y Linux |
| Sesión | Cookie firmada `HttpOnly`, `SameSite=Lax` | El front y la API comparten origen detrás de nginx: no hay tokens que guardar en JS |

> `DATABASE_URL` sigue disponible para instalaciones anteriores; PostgreSQL usa las variables `DB_*`.

## Estructura

```
backend/
├── app/
│   ├── main.py         Creación de la app (create_app) y protección de /api
│   ├── config.py       Variables de entorno
│   ├── extensions.py   db y migraciones
│   ├── errors.py       Errores con formato uniforme
│   ├── utils.py        Fechas, montos, paginación
│   ├── cli.py          Comandos: init-db, seed, crear-usuario
│   ├── models/         Tablas (modelo de datos v1.0 + auditoría)
│   ├── schemas/        Validación de entrada
│   ├── routes/         Endpoints por módulo
│   ├── services/       Lógica de negocio (traslapes, pago→movimiento, reportes, PDF)
│   ├── security/       Sesión, permisos, hash de contraseñas
│   └── static/terminos.txt   Texto del PDF de términos (EJEMPLO: reemplazar con el de la clienta)
├── migrations/         Migraciones Alembic
├── tests/              Pruebas automáticas (pytest)
├── scripts/            iniciar/detener backend (.bat y .sh)
├── docs/API.md         Guía de la API para el front  ← compártela con tu compañero
├── docs/nginx-api.conf Bloque para nginx
├── run.py              Arranque con waitress
├── requirements.txt
└── .env.example
```

## Puesta en marcha

Windows (PowerShell o CMD), dentro de `backend\`:

```bat
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
copy .env.example .env
```

Linux:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
```

Edita `.env` con los datos de PostgreSQL. Crea la base de datos una vez y aplica las migraciones:

```bash
flask --app app.main db upgrade        # crea las tablas con las migraciones
flask --app app.main seed --demo       # catálogos + usuario inicial + datos FICTICIOS
python run.py                          # http://127.0.0.1:3000/api/salud
```

Usuario inicial del seed: `terapeuta@demo.local` / `Demo12345`.
Para otro usuario: `flask --app app.main crear-usuario`. Sin `--demo`, el seed solo carga catálogos y el usuario.

### Preparar PostgreSQL

```sql
CREATE DATABASE consultorio;
```
```
DB_HOST=localhost
DB_NAME=consultorio
DB_USER=postgres
DB_PASSWORD=tu_contrasena
DB_PORT=5432
DB_SSL=false
PORT=3000
```

### Integración con nginx (demo)

1. Agrega el bloque de `docs/nginx-api.conf` dentro de `server { }` en `demo/nginx.conf`.
2. En `demo/iniciar.bat` llama también a `backend\scripts\iniciar-backend.bat`, y en `detener.bat` a `detener-backend.bat` (igual con los `.sh` en Linux).
3. Abre `http://localhost:8080`: el front se sirve por nginx y `/api/...` llega al backend.

## Pruebas

```bash
python -m pytest -q
```

Cubren las reglas críticas que pide la documentación: traslape de sesiones, relación pago–movimiento,
cálculo de totales, acceso sin sesión y auditoría del expediente.

## Migraciones (cuando cambie el modelo)

```bash
flask --app app.main db migrate -m "descripcion del cambio"
flask --app app.main db upgrade
```
Nunca modificar la base a mano; siempre por migración.

## Decisiones tomadas (revisar con el equipo)

- **No se borran consultantes**: cambian de estado (`Activo`, `En pausa`, `Alta`).
- **Expediente** se crea automáticamente con el alta.
- **Traslapes**: un usuario no puede tener dos sesiones `programada`/`realizada` que se crucen → `409`.
  Las canceladas y reprogramadas liberan el horario.
- **Reprogramar** conserva la sesión original como `reprogramada` y crea una nueva `programada` (queda historial).
- **Meet**: el enlace se captura a mano y solo se guarda en sesiones `en_linea`.
- **Pagos**: estados `pagado`, `pendiente`, `cancelado`. Solo un pago `pagado` genera su ingreso en
  `movimientos_financieros`, en la misma transacción. Cancelarlo quita el ingreso; ese movimiento no se
  puede editar ni borrar directamente.
- **Montos** como `Numeric(12,2)` (decimal), nunca flotantes. En el JSON se envían como número con 2 decimales.
- **Fechas**: ISO 8601. Se guardan en la hora local de la clienta (`TIMEZONE`, por defecto Ciudad de México);
  si el front manda una fecha con zona (`Z` o `-06:00`) se convierte.
- **Auditoría**: tabla `auditoria` con quién consultó o modificó consultantes, expedientes y sesiones.
- **Importación de Excel**: columna `origen_migracion` en consultantes, sesiones, pagos y movimientos;
  el importador se hará cuando la clienta entregue un archivo de ejemplo anonimizado.
- **Mapa de seguimiento**: por ahora es texto libre en cada sesión, más el endpoint
  `/api/consultantes/{id}/seguimiento`, que arma el recorrido y el resumen del boceto de Israel.

## Pendiente / por confirmar

- Texto definitivo de términos y condiciones (`app/static/terminos.txt`).
- Roles: hoy solo existen `terapeuta` y `admin`; no hay acceso para consultantes.
- Límite de intentos de inicio de sesión, cifrado de campos clínicos y política de respaldos.
- Integración automática con Google Meet/Calendar (segunda etapa).
=======
# consultas_terapeuticas

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
>>>>>>> 5c8d13a6d41f3cdadf6d5ad4ad20b88515756f3a
