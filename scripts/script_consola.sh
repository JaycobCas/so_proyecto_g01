#!/bin/bash
# ==============================================================================
# Script: script_consola.sh
# Descripción: Crea un respaldo comprimido (.tar.gz) de un directorio dado.
# Uso: ./script_consola.sh <ruta_directorio>
# ==============================================================================

# Función de ayuda
mostrar_uso() {
    echo "Uso correcto: $0 <ruta_del_directorio>" >&2
}

# Validación 1: Verificar que se reciba exactamente 1 argumento
if [ $# -ne 1 ]; then
    echo "Error: Debe proporcionar exactamente una ruta de directorio." >&2
    mostrar_uso
    exit 1
fi

ORIGEN="$1"

# Validación 2: Verificar que la ruta exista y sea un directorio
if [ ! -d "$ORIGEN" ]; then
    echo "Error: '$ORIGEN' no existe o no es un directorio válido." >&2
    exit 2
fi

NOMBRE_BASE=$(basename "$ORIGEN")
FECHA=$(date +%Y%m%d_%H%M%S)
DESTINO="/tmp/respaldo_${NOMBRE_BASE}_${FECHA}.tar.gz"

echo "Iniciando respaldo de '$ORIGEN'..."
tar -czf "$DESTINO" -C "$(dirname "$ORIGEN")" "$NOMBRE_BASE"

# Verificar si el comando tar fue exitoso
if [ $? -eq 0 ]; then
    echo "Respaldo completado exitosamente en: $DESTINO"
    ls -lh "$DESTINO"
    exit 0
else
    echo "Error crítico al empaquetar el directorio." >&2
    exit 3
fi
