#!/usr/bin/env bash
# ============================================================
# 01_info_basica.sh
# Utilidad obligatoria (personaliza esto)
#
# Qué hace:
# - Muestra información básica útil para un administrador.
#
# Personaliza:
# - Cambia el título, añade mejoras, añade validación, etc.
# ============================================================

echo "-----------------------------------------------"
echo "INFORMACIÓN BÁSICA"
echo "-----------------------------------------------"

echo "Usuario actual: $(whoami)"
echo "Equipo (hostname): $(hostname)"
echo "Carpeta actual: $(pwd)"
echo "Fecha/hora: $(date)"
echo ""
echo "Disco (df -h):"
df -h | head -n 10
echo ""
