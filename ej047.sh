#!/bin/bash
# Validar parámetros
# Script que exige exactamente dos parámetros: si no los recibe muestra la sintaxis correcta y sale con código 1; si los recibe, los muestra numerados.


# En este ejercicio se vuelve a pedir parámetros luego con el if y el operador -ne calculamos que si no hay exactamento dos parámetros muestra que se requieren dos
# y la sintaxis correcta. Si hay dos parámetros se muestran.
if [ $# -ne 2 ]; then
    echo "Se requieren exactamente 2 parámetros."
    echo "Sintaxis correcta: $0 <parametro1> <parametro2>"
    exit 1
fi

echo "1. $1"
echo "2. $2"
