#!/bin/bash
# ¿Fichero o directorio?
# Recibe una ruta como parámetro e indica si es un fichero regular, un directorio o no existe (usa if / elif / else).

# Como en el ejercicio anterior no hace falta pedirle nada al usuario.
# Con if -f estamos comprobando si es un fichero, con elif -d comprobamos si es un directorio
# Si no es nada de esto mostraremos que no existe o no es válido.
if [ $# -eq 0 ]; then
    echo "Error: Debes introducir un nombre de fichero o directorio como parámetro." >&2
    exit 1
fi

if [ -f "$1" ]; then
    echo "Es un fichero regular."
elif [ -d "$1" ]; then
    echo "Es un directorio."
else
    echo "No existe o no es válido."
fi
