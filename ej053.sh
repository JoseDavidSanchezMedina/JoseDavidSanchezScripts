#!/bin/bash
# Vocal o consonante
# Pide una letra y di si es vocal o consonante usando case con patrones. Controla que se introduzca una única letra.



#Solicitamos al usuario que introduzca una letra.
#Con el if comparamos el valor de la variable con lo que hay dentro de los corchetes si no es una letra tanto minucula como mayuscula dará resultado error.
#Con el case comparamos el valor de la variable con el valor del case, en este caso comparará si la letra es vocal si lo es mostrará si no dará el resultado por defecto que es consonante.

read -p "Introduce una única letra: " letra

if [[ ! "$letra" =~ ^[a-zA-Z]$ ]]; then
    echo "Debes introducir una única letra." >&2
    exit 1
fi

case "$letra" in
    [aAeEiIoOuU])
        echo "'$letra' es una vocal."
        ;;
    *)
        echo "'$letra' es una consonante."
        ;;
esac
