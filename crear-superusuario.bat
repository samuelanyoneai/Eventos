@echo off
echo ========================================
echo Crear Superusuario en Docker
echo ========================================
echo.

docker-compose exec web python manage.py createsuperuser

echo.
echo ========================================
echo Superusuario creado exitosamente!
echo ========================================
echo.
echo Ahora puedes acceder al panel de administración en:
echo   http://localhost:8000/admin
echo.
pause

