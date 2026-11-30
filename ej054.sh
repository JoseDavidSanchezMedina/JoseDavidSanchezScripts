#!/bin/bash
# Opciones de comando
# Script que admita las opciones -f (fecha), -u (usuario), -d (directorio) y -h (ayuda) como primer parámetro, resolviéndolas con case.



#En este ejercicio se nos pide que trabajemos con un parámetro por lo que en el case irá la variable $1 que guarda el primer paraámetro.
#Según la opción que añada el usuario se comparará con los valores contenidos dentro del case y mostrará el resultado establecido.

case "$1" in
    -f)
        date
        ;;
    -u)
        whoami
        ;;
    -d)
        pwd
        ;;
    -h)
        echo "Opciones disponibles de $0: "
        echo "  -f  Muestra la fecha y hora actuales"
        echo "  -u  Muestra el usuario actual"
        echo "  -d  Muestra el directorio actual"
        echo "  -h  Muestra la ayuda"
        ;;
    *)
        echo "Opción '$1' no válida." >&2
        echo "Usa -h para ver la ayuda." >&2
        exit 1
        ;;
esac
