#!/usr/bin/env bash
# ============================================================
# Administrator Utilities - lanzador principal (menú)
# Curso: IFCD070PO - Linux
#
# Cómo usar:
#   1) Dar permisos: chmod +x admin_utils.sh util/*.sh
#   2) Ejecutar:    ./admin_utils.sh
#
# Nota docente:
# - Este archivo es el "pegamento". Las utilidades viven en /util
# - Python se ejecuta con: python3 util/xx_utilidad.py
# ============================================================

set -u  # error si usamos variables no definidas

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
UTIL_DIR="$PROJECT_DIR/util"
DATA_DIR="$PROJECT_DIR/data"

pause() { read -r -p "Pulsa ENTER para continuar..." _; }

header() {
  clear
  echo "==============================================="
  echo "        ADMINISTRATOR UTILITIES (IFCD070PO)     "
  echo "==============================================="
  echo "Fecha: $(date)"
  echo "Equipo: $(hostname)   Usuario: $(whoami)"
  echo "-----------------------------------------------"
}

show_menu() {
  echo "Elige una opción:"
  echo " 1) Mi utilidad (obligatoria)"
  echo " 2) Diagnóstico de red (ejemplo)"
  echo " 3) Informe rápido de sistema (Python simple)"
  echo " 4) Ver utilidades instaladas en /util"
  echo " 0) Salir"
  echo ""
}

list_utils() {
  echo "Utilidades disponibles en $UTIL_DIR:"
  ls -1 "$UTIL_DIR" | sed 's/^/ - /'
  echo ""
}

run_script() {
  local script_path="$1"
  if [[ ! -f "$script_path" ]]; then
    echo "ERROR: no existe: $script_path"
    return 1
  fi
  if [[ "$script_path" == *.sh ]]; then
    bash "$script_path"
  elif [[ "$script_path" == *.py ]]; then
    python3 "$script_path"
  else
    echo "ERROR: extensión no soportada: $script_path"
    return 1
  fi
}

while true; do
  header
  show_menu
  read -r -p "Opción: " opt
  case "$opt" in
    1) header; run_script "$UTIL_DIR/01_mi_utilidad.sh"; pause ;;
    2) header; run_script "$UTIL_DIR/02_red_diagnostico.sh"; pause ;;
    3) header; run_script "$UTIL_DIR/03_sistema_info.py"; pause ;;
    4) header; list_utils; pause ;;
    0) echo "Saliendo..."; exit 0 ;;
    *) echo "Opción no válida."; pause ;;
  esac
done
