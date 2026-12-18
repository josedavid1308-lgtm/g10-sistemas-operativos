#!/bin/bash
# Script de consola: copia de seguridad de una carpeta

# Validacion 1: debe llegar exactamente un argumento
if [ $# -ne 1 ]; then
    echo "Error: falta la carpeta a respaldar."
    echo "Uso: $0 carpeta"
    exit 1
fi

origen="$1"

# Validacion 2: la carpeta debe existir
if [ ! -d "$origen" ]; then
    echo "Error: la carpeta $origen no existe."
    exit 2
fi

# prepara la carpeta de destino y el nombre del archivo con fecha
destino="$HOME/copias"
mkdir -p "$destino"
archivo="$destino/respaldo_$(date +%y%m%d_%H%M%S).tar.gz"

#crea la copia comprimida; si tar falla, sale con error
if tar -czf "$archivo" "$origen" 2>/dev/null; then
    echo "copia creada: $archivo"
    exit 0
else
    echo "Error: no se pudo crear la copia."
    exit 3
fi
