#!/bin/bash
# Contando entradas
# Muestra cuántos ficheros y cuántos directorios hay en el directorio actual (sin contar ocultos).

# Con ls -l listamos el contenido. Con grep '^-' filtramos las lineas que empiezan por guion (ficheros)
# Con '^d' las que empiezan con d  (directorios). Contamos ambas con wc -l
echo -n "Ficheros: "
ls -l | grep '^-' | wc -l
echo -n "Directorios: "
ls -l | grep '^d' | wc -l
