#!/bin/bash
# ==============================================================================
# Script: script_grafico.sh
# Descripción: Audita los archivos de una carpeta mostrando tipo, tamaño y permisos.
# Entorno: g01-grafica (Kubuntu) - Lanzador .desktop
# ==============================================================================

# Función para mostrar el encabezado del reporte
mostrar_encabezado() {
    echo "=============================================="
    echo "   AUDITORÍA DE ARCHIVOS - GRUPO 01 (YUMBO)   "
    echo "   Fecha: $(date)"
    echo "   Directorio: $1"
    echo "=============================================="
}

# Definir directorio a auditar (Carpeta personal del usuario)
DIRECTORIO="$HOME"

# Estructura condicional: verificar que el directorio exista
if [ ! -d "$DIRECTORIO" ]; then
    echo "Error: El directorio $DIRECTORIO no existe." >&2
    exit 1
fi

mostrar_encabezado "$DIRECTORIO"

contador=0

# Ciclo: recorrer cada elemento dentro del directorio
for elemento in "$DIRECTORIO"/*; do
    if [ -f "$elemento" ]; then
        nombre=$(basename "$elemento")
        permisos=$(stat -c "%A" "$elemento")
        tamano=$(du -h "$elemento" | cut -f1)
        echo "[ARCHIVO] $nombre | Permisos: $permisos | Tamaño: $tamano"
        contador=$((contador + 1))
    fi
done

echo "----------------------------------------------"
echo "Total de archivos regulares encontrados: $contador"
exit 0
