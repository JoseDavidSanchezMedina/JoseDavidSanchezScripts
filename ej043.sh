#!/bin/bash
# 43 — ¿Existe el fichero?
# Script que reciba un nombre de fichero como parámetro y muestre si existe o no. 
# Si no recibe parámetro, mostrará un error de uso y terminará con exit 1.


# Como nos pide que recibamos el nombre como parámetro no hará falta solicitar nada al usuario.
# El numero de parámetros se guardará en $#. Con el if verificamos si hay o no.
# Si no hay parametros mostraremos un mensaje de que debemos introducir un parámetro. El error lo redirigimos para que no aparezca.
# Si hay un parámetro con el otro if comprobaremos si existe o no con el -e que verifica si la ruta existe.

if [ $# -eq 0 ]; then
    echo "Error: Debes introducir un nombre de fichero como parámetro." >&2
    exit 1
fi

if [ -e "$1" ]; then
    echo "El fichero '$1' existe."
else
    echo "El fichero '$1' no existe."
fi
