#!/usr/bin/env bash
# run_dev.sh
# Script para configurar entorno, crear la base de datos y arrancar la app Flask (Linux/macOS)
# Uso: desde la raíz del repo: ./run_dev.sh
set -euo pipefail

REPO_ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
echo "Repo root: $REPO_ROOT_DIR"

VENV_DIR="$REPO_ROOT_DIR/.venv"
PYTHON_CMD=python3

# Comprueba si python3 existe
if ! command -v $PYTHON_CMD >/dev/null 2>&1; then
  if command -v python >/dev/null 2>&1; then
    PYTHON_CMD=python
  else
    echo "ERROR: No se encontró Python 3 en el sistema. Instala Python 3.8+ e inténtalo de nuevo." >&2
    exit 1
  fi
fi

# Crear y activar venv
if [ ! -d "$VENV_DIR" ]; then
  echo "Creando entorno virtual en $VENV_DIR..."
  $PYTHON_CMD -m venv "$VENV_DIR"
fi

# Activar el entorno virtual para este script
# shellcheck source=/dev/null
source "$VENV_DIR/bin/activate"

# Instalar dependencias
REQ_FILE="$REPO_ROOT_DIR/Proyecto-BD-LoL/requirements.txt"
if [ -f "$REQ_FILE" ]; then
  echo "Instalando dependencias desde $REQ_FILE..."
  pip install --upgrade pip
  pip install -r "$REQ_FILE"
else
  echo "No se encontró requirements.txt en Proyecto-BD-LoL. Instalando Flask por defecto..."
  pip install --upgrade pip
  pip install flask
fi

# Ir al backend
cd "$REPO_ROOT_DIR/Proyecto-BD-LoL/backend"

# Crear/Resetear la base de datos
if [ -f "mi_base_de_datos_lol.db" ]; then
  echo "Se detectó mi_base_de_datos_lol.db. Se eliminará y se regenerará al ejecutar inicializar_bd.py." 
fi

echo "Generando/recreando la base de datos (inicializar_bd.py)..."
$PYTHON_CMD inicializar_bd.py

# Arrancar la aplicación
echo "Arrancando la aplicación Flask en http://127.0.0.1:5000 (CTRL+C para parar)..."
$PYTHON_CMD app.py
