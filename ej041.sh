#!/bin/bash
# Positivo o negativo
# Pide un número y muestra si es positivo, negativo o cero.


# Solicitamos al usuario el numero para almacenarlo.
# Luego con if usaremos los operadores gt y lt para saber si la variables es mayor que 0 o menor.
# Si es amayor saldrá positivo, si es enor negativo, por último si no es ninguno de estos será 0.
read -p "Introduce un número: " numero

if [ "$numero" -gt 0 ]; then
    echo "El número es positivo."
elif [ "$numero" -lt 0 ]; then
    echo "El número es negativo."
else
    echo "El número es cero."
fi
