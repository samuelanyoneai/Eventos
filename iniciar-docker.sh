#!/bin/bash

echo "========================================"
echo "Sistema de Eventos Deportivos"
echo "Iniciando Docker..."
echo "========================================"
echo ""

# Verificar si Docker está corriendo
if ! command -v docker &> /dev/null; then
    echo "[ERROR] Docker no está instalado"
    echo "Por favor, instala Docker desde: https://docs.docker.com/get-docker/"
    exit 1
fi

echo "[1/5] Deteniendo contenedores existentes (si hay)..."
docker-compose down

echo ""
echo "[2/5] Construyendo imágenes de Docker..."
docker-compose build

if [ $? -ne 0 ]; then
    echo "[ERROR] Error al construir las imágenes"
    exit 1
fi

echo ""
echo "[3/5] Iniciando contenedores..."
docker-compose up -d

if [ $? -ne 0 ]; then
    echo "[ERROR] Error al iniciar los contenedores"
    exit 1
fi

echo ""
echo "[4/5] Esperando a que la base de datos esté lista..."
sleep 10

echo ""
echo "[5/5] Verificando estado de los contenedores..."
docker-compose ps

echo ""
echo "========================================"
echo "¡Despliegue completado exitosamente!"
echo "========================================"
echo ""
echo "La aplicación está disponible en:"
echo "  - Aplicación Principal: http://localhost:8000"
echo "  - Panel de Administración: http://localhost:8000/admin"
echo "  - Lista de Equipos: http://localhost:8000/equipos/"
echo ""
echo "Para ver los logs en tiempo real:"
echo "  docker-compose logs -f"
echo ""
echo "Para detener los contenedores:"
echo "  docker-compose down"
echo ""

