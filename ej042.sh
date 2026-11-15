#!/bin/bash
# Par o impar
# Pide un número y muestra si es par o impar usando el operador módulo.


# Pedimos al usuario un numero para almacenarlo en una variable.
# Con el if y una operación matematica sabremos si es par o no, si el resto de dividir la variable entre 2 es 0 es par sino impar.
read -p "Introduce un número: " numero

if [ $((numero % 2)) -eq 0 ]; then
    echo "El número es par."
else
    echo "El número es impar."
fi
