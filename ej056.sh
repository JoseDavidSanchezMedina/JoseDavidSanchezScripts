#!/bin/bash
# Año bisiesto
# Pide un año y determina si es bisiesto (divisible entre 4 y no entre 100, salvo que lo sea entre 400).


#Solicitamos al usuario un año que almacenaremos en la variable anio.
#Con el if nos aseguramos que la variable contenga solo numeros.
# Con el otro if realizamos los calculos que nos permitirá saber si es bisiesto o no
read -p "Introduce un año: " anio

if [[ ! "$anio" =~ ^[0-9]+$ ]]; then
    echo "Debes introducir un año numérico válido." >&2
    exit 1
fi

if [[ ( $((anio % 4)) -eq 0 && $((anio % 100)) -ne 0 ) || $((anio % 400)) -eq 0 ]]; then
    echo "El año $anio es bisiesto."
else
    echo "El año $anio no es bisiesto."
fi
