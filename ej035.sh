#!/bin/bash
# Contar vocales
# Pide el nombre de un fichero y muestra cuántas vocales contiene en total (usa tr y wc).

# Almacenamos el nombre del fichero en una variable.
# Con tr -cd lo que estamos haciendo es que todo aquello que no sea lo que está entre ' ' lo borre, en este caso solo buscara vocales.
# Va buscando en el fichero y contamos el total con el wc -m
read -p "Nombre del fichero: " fichero
tr -cd 'aeiouAEIOU' < "$fichero" | wc -m
