#!/bin/bash
# Suma con awk
# Suma el tamaño en bytes de todos los ficheros del directorio actual usando ls -l y awk.

# Listamos el contenido, luego con awk ^- filtramos las lineas que comienzen por -.
# Luego almacenamos el valor de la 5 columna (tamaño) en la variable suma.
# Con END mostramos el total de la suma.

ls -l | awk '/^-/ {suma += $5} END {print "Total bytes:", suma}'
