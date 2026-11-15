#!/bin/bash
# El mayor de dos
# Pide dos números y muestra cuál es mayor, o si son iguales.



# Solicitamos al usuario dos numeros para poder compararlos.
# Luego con if y operadores gt y lt comprobamos cual de ellos es mayor. Si ninguno es mayor mostrará que son iguales.
read -p "Introduce el primer número: " n1
read -p "Introduce el segundo número: " n2

if [ "$n1" -gt "$n2" ]; then
    echo "El mayor es $n1"
elif [ "$n2" -gt "$n1" ]; then
    echo "El mayor es $n2"
else
    echo "Los dos números son iguales."
fi
