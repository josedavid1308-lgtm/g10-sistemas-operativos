#!/bin/bash
# script para respaldar archivos de texto

#funcion que hace todo el respaldo
respaldar () {
    echo "iniciando respaldo de archivos..."
    #crea la carpeta respaldo; -p evita error si ya existe
    mkdir -p "$HOME/respaldo"
    #ciclo: recorre cada archivo .txt de la carpeta personal
    for archivo in "$HOME"/*.txt; do
        #condicional: solo copia si el archivo existe de verdad
        if [ -f "$archivo" ]; then
            cp "$archivo" "$HOME/respaldo/"
            echo "archivo copiado: $archivo"
        fi
    done
    echo "respaldo terminado correctamente."
}

#llama a la funcion para que se ejecute
respaldar
#espera un enter para que la terminal no se cierre sola
read -p "pulsa enter para cerrar"
