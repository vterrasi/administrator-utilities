#!/usr/bin/env bash
# ============================================================
# 02_red_diagnostico.sh
# Ejemplo de utilidad de red (modelo)
#
# Qué hace:
# - Muestra IPs del equipo
# - Muestra rutas (ip route)
# - Prueba ping a una IP indicada por el usuario
# ============================================================

echo "-----------------------------------------------"
echo "DIAGNÓSTICO DE RED"
echo "-----------------------------------------------"
echo ""

echo "[1/3] Interfaces e IPs (ip -br a):"
ip -br a
echo ""

echo "[2/3] Rutas (ip route):"
ip route
echo ""

read -r -p "Introduce la IP de un compañero para hacer ping: " TARGET_IP
if [[ -z "$TARGET_IP" ]]; then
  echo "ERROR: no has introducido ninguna IP."
  exit 1
fi

echo "[3/3] Ping a $TARGET_IP (4 intentos):"
ping -c 4 -W 1 "$TARGET_IP"
echo ""
echo "Si no responde, revisa: IP correcta, misma red, firewall (ufw)."
