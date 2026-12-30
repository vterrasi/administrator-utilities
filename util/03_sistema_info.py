#!/usr/bin/env python3
"""
03_sistema_info.py
Python sencillo (sin librerías extra) para mostrar info básica con formato.
"""

import os
import platform
import getpass
import shutil
from datetime import datetime

def bytes_to_gb(b: int) -> float:
    return round(b / (1024**3), 2)

print("-----------------------------------------------")
print("INFORME RÁPIDO DE SISTEMA (PYTHON)")
print("-----------------------------------------------")
print("Fecha/hora:", datetime.now().strftime("%Y-%m-%d %H:%M:%S"))
print("Usuario:", getpass.getuser())
print("Equipo:", platform.node())
print("Sistema:", platform.system(), platform.release())
print("Arquitectura:", platform.machine())
print("Carpeta actual:", os.getcwd())
print("")

total, used, free = shutil.disk_usage(os.path.expanduser("~"))
print("Disco en HOME:")
print(" - Total (GB):", bytes_to_gb(total))
print(" - Usado (GB):", bytes_to_gb(used))
print(" - Libre (GB):", bytes_to_gb(free))
print("")
print("Consejo: integra esta utilidad como 'Sistema' en tu producto final.")
