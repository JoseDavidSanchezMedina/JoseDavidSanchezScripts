#!/bin/bash
# Shells del sistema
# Muestra la lista de shells distintas que aparecen en /etc/passwd y cuántos usuarios usa cada una.

# Con cut -d: -7 extraemos la columna 7 que es la de shell, luego ordenamos para que las repetidas se junten.
# Por último con uniq eliminamos las lineas repetidas, con -c lo que hacemos es contar el numero de veces qeu se repite y se añade a la izq.
cut -d: -f7 /etc/passwd | sort | uniq -c
