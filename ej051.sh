#!/bin/bash
# ¿Eres root?
# Comprueba si el script se está ejecutando como root; si no, avisa de que hacen falta privilegios y termina con código 1.


# Comprobamos que el usuario actual sea root con el if $EUID -ne 0

if [[ "$EUID" -ne 0 ]]; then
    echo "Hacen falta privilegios de root para ejecutar este script."
    exit 1
fi

echo "Estás ejecutando el script como root."
