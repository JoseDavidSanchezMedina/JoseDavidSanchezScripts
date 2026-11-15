#!/bin/bash
# Buscar y contar
# Pide una palabra y un fichero, y muestra cuántas líneas del fichero la contienen y cuáles son (con número de línea).

# Solicitamos al usuario la palabra y el fichero.
# Con grep -ic contamos el numero de coincidencias (c) ignorando mayúsuclas y minúsculas.
# Con -in mostramos la linea encontrada junto al número de linea exacta

read -p "Palabra a buscar: " palabra
read -p "Nombre del fichero: " fichero
echo "Líneas encontradas:"
grep -ic "$palabra" "$fichero"
grep -in "$palabra" "$fichero"
