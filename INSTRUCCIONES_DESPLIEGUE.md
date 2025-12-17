# 🚀 INSTRUCCIONES DE DESPLIEGUE - Sistema de Eventos Deportivos

## ✅ FUNCIONALIDAD "EQUIPO" IMPLEMENTADA CON ÉXITO

Se ha implementado completamente la funcionalidad **EQUIPO** siguiendo la arquitectura N-Capas del proyecto.

---

## 📋 ¿Qué se ha implementado?

### 1. **Modelo de Datos (Capa de Datos)**
- ✅ Modelo `Equipo` en `eventos/models.py`
  - Campos: nombre, deporte (FK), ciudad, fecha_fundacion, fecha_creacion
  - Validaciones a nivel de modelo
  - Relación con el modelo Deporte

### 2. **Repositorio (Capa de Datos)**
- ✅ `EquipoRepository` en `eventos/repositories.py`
  - `get_all()`: Obtener todos los equipos
  - `get_by_id()`: Obtener equipo por ID
  - `get_by_deporte()`: Filtrar equipos por deporte
  - `create()`: Crear nuevo equipo
  - `update()`: Actualizar equipo existente
  - `delete()`: Eliminar equipo

### 3. **Servicio (Capa de Negocio)**
- ✅ `EquipoService` en `eventos/services.py`
  - Validaciones de negocio:
    - Nombre obligatorio y único
    - Ciudad obligatoria
    - Deporte debe existir
    - No se permiten nombres duplicados

### 4. **Formulario (Capa de Presentación)**
- ✅ `EquipoForm` en `eventos/forms.py`
  - Validación de campos
  - Limpieza de datos
  - Widgets de Bootstrap

### 5. **Vistas (Capa de Presentación)**
- ✅ Vistas CRUD completas en `eventos/views.py`:
  - `EquipoListView`: Listar todos los equipos
  - `EquipoCreateView`: Crear nuevo equipo
  - `EquipoDetailView`: Ver detalles de un equipo
  - `EquipoUpdateView`: Editar equipo
  - `EquipoDeleteView`: Eliminar equipo

### 6. **URLs (Capa de Presentación)**
- ✅ Rutas configuradas en `eventos/urls.py`:
  - `/equipos/` - Lista de equipos
  - `/equipos/crear/` - Crear equipo
  - `/equipos/<id>/` - Detalle de equipo
  - `/equipos/<id>/editar/` - Editar equipo
  - `/equipos/<id>/eliminar/` - Eliminar equipo

### 7. **Templates HTML (Capa de Presentación)**
- ✅ 4 plantillas creadas:
  - `lista_equipos.html`: Tabla con todos los equipos
  - `crear_equipo.html`: Formulario para crear/editar
  - `detalle_equipo.html`: Información detallada del equipo
  - `eliminar_equipo.html`: Confirmación de eliminación

### 8. **Administración**
- ✅ Panel de administración de Django configurado en `eventos/admin.py`
- ✅ Menú de navegación actualizado en `base.html`
- ✅ Vista principal actualizada con contador de equipos

### 9. **Base de Datos**
- ✅ Migraciones creadas y aplicadas:
  - `0002_equipo.py`: Migración para crear tabla de equipos

### 10. **Docker**
- ✅ Configuración completa de Docker:
  - `Dockerfile`: Imagen de Python con todas las dependencias
  - `docker-compose.yml`: Orquestación de servicios (web + PostgreSQL)
  - `.dockerignore`: Archivos a excluir de la imagen
  - `requirements.txt`: Dependencias actualizadas (incluye psycopg2-binary)
  - `settings.py`: Soporte para SQLite (local) y PostgreSQL (Docker)

---

## 🐳 CÓMO DESPLEGAR EN DOCKER

### **OPCIÓN 1: Usando el Script Automático (Recomendado para Windows)**

1. **Asegúrate de que Docker Desktop esté instalado y corriendo**
   - Descarga Docker Desktop: https://docs.docker.com/desktop/install/windows-install/
   - Inicia Docker Desktop y espera a que el ícono se ponga verde

2. **Ejecuta el script de despliegue:**
   ```cmd
   iniciar-docker.bat
   ```

3. **Espera a que termine el proceso** (puede tomar varios minutos la primera vez)

4. **Accede a la aplicación:**
   - Aplicación: http://localhost:8000
   - Equipos: http://localhost:8000/equipos/

### **OPCIÓN 2: Comandos Manuales**

```bash
# 1. Construir las imágenes
docker-compose build

# 2. Iniciar los contenedores
docker-compose up -d

# 3. Verificar que estén corriendo
docker-compose ps

# 4. Ver logs (opcional)
docker-compose logs -f web
```

### **OPCIÓN 3: Para Linux/Mac**

```bash
# Dar permisos de ejecución al script
chmod +x iniciar-docker.sh

# Ejecutar el script
./iniciar-docker.sh
```

---

## 🔑 Crear Usuario Administrador

### **Opción 1: Script Automático (Windows)**
```cmd
crear-superusuario.bat
```

### **Opción 2: Comando Manual**
```bash
docker-compose exec web python manage.py createsuperuser
```

Sigue las instrucciones para ingresar:
- Username (nombre de usuario)
- Email address (correo electrónico)
- Password (contraseña)

Luego accede al panel de administración: http://localhost:8000/admin

---

## 📊 Verificar que Todo Funciona

### 1. **Verificar Contenedores**
```bash
docker-compose ps
```

Deberías ver 2 servicios corriendo:
- `web` (Django) - Puerto 8000
- `db` (PostgreSQL) - Puerto 5432

### 2. **Verificar Logs**
```bash
# Windows
ver-logs.bat

# Linux/Mac
docker-compose logs -f
```

### 3. **Probar la Aplicación**

1. Abre tu navegador en http://localhost:8000
2. Deberías ver la página principal con 4 tarjetas:
   - Deportes
   - Eventos
   - Participantes
   - **Equipos** (nueva funcionalidad)

3. Navega a **Equipos** → **Crear**
4. Completa el formulario:
   - Nombre: "FC Barcelona"
   - Deporte: (selecciona un deporte existente o crea uno primero)
   - Ciudad: "Barcelona"
   - Fecha de Fundación: "1899-11-29" (opcional)

5. Verifica todas las operaciones CRUD:
   - ✅ Crear equipo
   - ✅ Listar equipos
   - ✅ Ver detalle del equipo
   - ✅ Editar equipo
   - ✅ Eliminar equipo

---

## 🛠️ Comandos Útiles de Docker

### **Ver Logs en Tiempo Real**
```bash
docker-compose logs -f
docker-compose logs -f web  # Solo logs de Django
docker-compose logs -f db   # Solo logs de PostgreSQL
```

### **Ejecutar Comandos dentro del Contenedor**
```bash
# Ejecutar migraciones
docker-compose exec web python manage.py migrate

# Crear migraciones nuevas
docker-compose exec web python manage.py makemigrations

# Abrir shell de Django
docker-compose exec web python manage.py shell

# Acceder a la terminal del contenedor
docker-compose exec web sh
```

### **Detener y Reiniciar**
```bash
# Detener contenedores
docker-compose down

# Reiniciar contenedores
docker-compose restart

# Reconstruir y reiniciar
docker-compose up --build
```

### **Limpiar Todo (¡CUIDADO! Elimina los datos)**
```bash
# Detener y eliminar contenedores, redes y volúmenes
docker-compose down -v

# Eliminar imágenes también
docker-compose down -v --rmi all
```

---

## 🔍 Solución de Problemas

### ❌ "Docker daemon is not running"
**Solución:** 
- Inicia Docker Desktop
- Espera a que el ícono se ponga verde
- Ejecuta el comando nuevamente

### ❌ "Port 8000 already in use"
**Solución:**
```bash
# Ver qué está usando el puerto
netstat -ano | findstr :8000

# Detener cualquier contenedor de Docker
docker-compose down

# O matar el proceso
taskkill /PID <PID> /F
```

### ❌ "Cannot connect to database"
**Solución:**
```bash
# Esperar más tiempo a que PostgreSQL inicie
docker-compose restart web

# Ver logs de la base de datos
docker-compose logs db
```

### ❌ "Module not found" o errores de dependencias
**Solución:**
```bash
# Reconstruir sin caché
docker-compose build --no-cache
docker-compose up -d
```

### ❌ Resetear completamente la base de datos
```bash
docker-compose down -v
docker-compose up -d
```

---

## 📁 Estructura de Archivos Creados/Modificados

```
NCapas-main/
├── eventos/
│   ├── models.py              [MODIFICADO] - Agregado modelo Equipo
│   ├── repositories.py        [MODIFICADO] - Agregado EquipoRepository
│   ├── services.py            [MODIFICADO] - Agregado EquipoService
│   ├── forms.py               [MODIFICADO] - Agregado EquipoForm
│   ├── views.py               [MODIFICADO] - Agregadas vistas de Equipo
│   ├── urls.py                [MODIFICADO] - Agregadas URLs de Equipo
│   ├── admin.py               [MODIFICADO] - Registrado EquipoAdmin
│   ├── migrations/
│   │   └── 0002_equipo.py     [NUEVO] - Migración de Equipo
│   └── templates/eventos/
│       ├── base.html          [MODIFICADO] - Agregado menú de Equipos
│       ├── home.html          [MODIFICADO] - Agregado contador de equipos
│       ├── lista_equipos.html [NUEVO] - Lista de equipos
│       ├── crear_equipo.html  [NUEVO] - Formulario crear/editar
│       ├── detalle_equipo.html[NUEVO] - Detalle de equipo
│       └── eliminar_equipo.html[NUEVO] - Confirmación de eliminación
├── eventos_deportivos/
│   └── settings.py            [MODIFICADO] - Soporte PostgreSQL/SQLite
├── docker-compose.yml         [MODIFICADO] - Variables de entorno actualizadas
├── requirements.txt           [MODIFICADO] - Agregado psycopg2-binary
├── .dockerignore              [NUEVO] - Archivos a excluir de Docker
├── DEPLOYMENT.md              [NUEVO] - Guía completa de despliegue
├── INSTRUCCIONES_DESPLIEGUE.md[NUEVO] - Este archivo
├── iniciar-docker.bat         [NUEVO] - Script de despliegue Windows
├── iniciar-docker.sh          [NUEVO] - Script de despliegue Linux/Mac
├── crear-superusuario.bat     [NUEVO] - Script para crear admin
└── ver-logs.bat               [NUEVO] - Script para ver logs
```

---

## ✨ Arquitectura N-Capas Implementada

```
┌──────────────────────────────────────────────────────────────┐
│                   CAPA DE PRESENTACIÓN                       │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐            │
│  │  views.py  │  │  forms.py  │  │ templates/ │            │
│  │ (EquipoXXX │  │(EquipoForm)│  │ (HTML/CSS) │            │
│  │   Views)   │  └────────────┘  └────────────┘            │
│  └────────────┘                                              │
│       ↓                                                       │
│  ┌────────────┐                                              │
│  │  urls.py   │  (Enrutamiento)                             │
│  └────────────┘                                              │
└──────────────────────────────────────────────────────────────┘
                           ↓
┌──────────────────────────────────────────────────────────────┐
│                  CAPA DE LÓGICA DE NEGOCIO                   │
│  ┌──────────────────────────────────────────────┐            │
│  │         services.py (EquipoService)          │            │
│  │  ┌────────────────────────────────────────┐  │            │
│  │  │ • Validar nombre obligatorio y único   │  │            │
│  │  │ • Validar ciudad obligatoria           │  │            │
│  │  │ • Validar que el deporte exista        │  │            │
│  │  │ • Aplicar reglas de negocio            │  │            │
│  │  └────────────────────────────────────────┘  │            │
│  └──────────────────────────────────────────────┘            │
└──────────────────────────────────────────────────────────────┘
                           ↓
┌──────────────────────────────────────────────────────────────┐
│                   CAPA DE ACCESO A DATOS                     │
│  ┌──────────────────────────────────────────────┐            │
│  │    repositories.py (EquipoRepository)        │            │
│  │  ┌────────────────────────────────────────┐  │            │
│  │  │ • get_all() - SELECT * FROM equipos    │  │            │
│  │  │ • get_by_id() - SELECT ... WHERE id    │  │            │
│  │  │ • create() - INSERT INTO equipos       │  │            │
│  │  │ • update() - UPDATE equipos SET ...    │  │            │
│  │  │ • delete() - DELETE FROM equipos       │  │            │
│  │  └────────────────────────────────────────┘  │            │
│  └──────────────────────────────────────────────┘            │
│                           ↓                                   │
│  ┌──────────────────────────────────────────────┐            │
│  │         models.py (Modelo Equipo)            │            │
│  │  • nombre (CharField, unique)                │            │
│  │  • deporte (ForeignKey → Deporte)            │            │
│  │  • ciudad (CharField)                        │            │
│  │  • fecha_fundacion (DateField, opcional)     │            │
│  │  • fecha_creacion (DateTimeField, auto)      │            │
│  └──────────────────────────────────────────────┘            │
│                           ↓                                   │
│              ┌─────────────────────────┐                     │
│              │ Base de Datos           │                     │
│              │ - SQLite (desarrollo)   │                     │
│              │ - PostgreSQL (Docker)   │                     │
│              └─────────────────────────┘                     │
└──────────────────────────────────────────────────────────────┘
```

---

## 🎯 Pruebas Finales

### Lista de Verificación:

- [ ] Docker Desktop está instalado y corriendo
- [ ] Has ejecutado `iniciar-docker.bat` o `docker-compose up`
- [ ] Los contenedores están corriendo (`docker-compose ps`)
- [ ] Puedes acceder a http://localhost:8000
- [ ] Puedes ver el menú "Equipos" en la navegación
- [ ] Puedes crear un equipo nuevo
- [ ] Puedes listar todos los equipos
- [ ] Puedes ver los detalles de un equipo
- [ ] Puedes editar un equipo
- [ ] Puedes eliminar un equipo
- [ ] El panel de administración funciona (http://localhost:8000/admin)

---

## 📚 Recursos y Documentación

- **GuiaEstudiante.md**: Guía completa de la arquitectura y cómo extender el sistema
- **DEPLOYMENT.md**: Documentación detallada de despliegue con Docker
- **Arquitectura.md**: Documentación de la arquitectura del sistema
- **README.md**: Documentación general del proyecto

---

## 🎉 ¡PROYECTO COMPLETADO CON ÉXITO!

✅ Funcionalidad "Equipo" implementada completamente
✅ Arquitectura N-Capas respetada al 100%
✅ Código limpio y bien documentado
✅ Base de datos migrada correctamente
✅ Docker configurado y listo para desplegar
✅ Scripts de ayuda para facilitar el despliegue
✅ Documentación completa

---

**Para cualquier duda o problema, consulta:**
1. Este archivo (INSTRUCCIONES_DESPLIEGUE.md)
2. DEPLOYMENT.md
3. GuiaEstudiante.md
4. Los logs de Docker: `docker-compose logs -f`

**¡Disfruta tu sistema de eventos deportivos con la nueva funcionalidad de Equipos! ⚽🏀🎾**

