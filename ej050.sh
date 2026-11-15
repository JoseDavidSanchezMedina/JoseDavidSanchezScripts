#!/bin/bash
# Cadenas
# Pide dos cadenas: comprueba si la primera está vacía y si ambas son iguales o distintas.


# Solicitamos al usuario dos valores y los almacenamos.
# Con if -z comprueba si la cadena está vacia, según el resultado muestra una u otra opción.
# Luego con el otro if comparamos, si son iguales mostrará que son iguales sino son distintas..
read -p "Introduce la primera cadena: " c1
read -p "Introduce la segunda cadena: " c2

if [ -z "$c1" ]; then
    echo "La primera cadena está vacía."
else
    echo "La primera cadena no está vacía."
fi

if [ "$c1" = "$c2" ]; then
    echo "Ambas cadenas son iguales."
else
    echo "Ambas cadenas son distintas."
fi
