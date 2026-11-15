#!/bin/bash
# 45 — Permisos
# Recibe un fichero como parámetro y comprueba, uno a uno, si tienes permiso de lectura, de escritura y de ejecución sobre él.



# Al igual que los dos ejercicios anteriores no es necsario pedir al usuario nada.
# Con if -r comprobamos los permisos de lectura, -w para escritura y -x para ejecutar.


if [ $# -eq 0 ]; then
    echo "Error: Debes introducir un nombre de fichero como parámetro." >&2
    exit 1
fi

if [ -r "$1" ]; then
    echo "Tienes permiso de lectura."
else
    echo "No tienes permiso de lectura."
fi

if [ -w "$1" ]; then
    echo "Tienes permiso de escritura."
else
    echo "No tienes permiso de escritura."
fi

if [ -x "$1" ]; then
    echo "Tienes permiso de ejecución."
else
    echo "No tienes permiso de ejecución."
fi
