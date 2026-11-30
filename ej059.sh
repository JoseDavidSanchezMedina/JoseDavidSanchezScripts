#!/bin/bash
# ¿Hay internet?
# Comprueba con un solo ping a 8.8.8.8 si hay conexión, decidiendo según el código de salida $?.



#Realizamos un solo ping, la -W establece un tiempo de espera para no bloquear el script en caso de que no haya red y silenciamos la salida para que no aparezca en pantalla
#Guardamos en una variable si tenemos exito o no y con el if se comprueba, si la variable es 0 mostrará que hay conexión si es 1 que no la hay.


ping -c 1 -W 2 8.8.8.8 &>/dev/null
estado_salida=$?

if [[ "$estado_salida" -eq 0 ]]; then
    echo "Hay conexión a Internet."
else
    echo "No hay conexión a Internet (código de salida: $estado_salida)."
fi
