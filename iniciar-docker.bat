@echo off
echo ========================================
echo Sistema de Eventos Deportivos
echo Iniciando Docker...
echo ========================================
echo.

REM Verificar si Docker está corriendo
docker --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Docker no está instalado o no está en el PATH
    echo Por favor, instala Docker Desktop desde: https://docs.docker.com/desktop/install/windows-install/
    pause
    exit /b 1
)

echo [1/5] Deteniendo contenedores existentes (si hay)...
docker-compose down

echo.
echo [2/5] Construyendo imágenes de Docker...
docker-compose build

if errorlevel 1 (
    echo [ERROR] Error al construir las imágenes
    pause
    exit /b 1
)

echo.
echo [3/5] Iniciando contenedores...
docker-compose up -d

if errorlevel 1 (
    echo [ERROR] Error al iniciar los contenedores
    pause
    exit /b 1
)

echo.
echo [4/5] Esperando a que la base de datos esté lista...
timeout /t 10 /nobreak >nul

echo.
echo [5/5] Verificando estado de los contenedores...
docker-compose ps

echo.
echo ========================================
echo ¡Despliegue completado exitosamente!
echo ========================================
echo.
echo La aplicación está disponible en:
echo   - Aplicación Principal: http://localhost:8000
echo   - Panel de Administración: http://localhost:8000/admin
echo   - Lista de Equipos: http://localhost:8000/equipos/
echo.
echo Para ver los logs en tiempo real:
echo   docker-compose logs -f
echo.
echo Para detener los contenedores:
echo   docker-compose down
echo.
pause

