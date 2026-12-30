# Administrator Utilities

Utilidades de administración de sistemas en **Bash y Python**, proyecto final del curso **IFCD070PO Sistema Operativo Linux** (30 h, Hazerta, enero–febrero de 2026).

## Qué contiene

Un lanzador interactivo con menú (`admin_utils.sh`) que ejecuta las utilidades de la carpeta `util/`:

| Utilidad | Qué hace |
|---|---|
| `util/01_info_basica.sh` | Información básica para un administrador: usuario, equipo, carpeta actual, fecha y uso de disco (`df -h`). |
| `util/02_red_diagnostico.sh` | Diagnóstico de red: interfaces e IPs (`ip -br a`), rutas (`ip route`) y ping a una IP indicada por el usuario. |
| `util/03_sistema_info.py` | Informe rápido de sistema en Python (sin librerías extra): fecha, usuario, equipo, sistema, arquitectura y espacio en disco del HOME. |

El menú también permite listar las utilidades instaladas en `util/`.

## Cómo ejecutarlo

Requisitos: Linux con Bash y Python 3.

```bash
chmod +x admin_utils.sh util/*.sh
./admin_utils.sh
```

Cada utilidad puede ejecutarse también por separado:

```bash
bash util/01_info_basica.sh
bash util/02_red_diagnostico.sh
python3 util/03_sistema_info.py
```

## Contexto

Proyecto formativo desarrollado durante el curso IFCD070PO, a partir de la estructura de menú propuesta en clase. No es una herramienta de producción.
