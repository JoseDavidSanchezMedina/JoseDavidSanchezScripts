#!/bin/bash
# UID más alto
# Muestra la línea de /etc/passwd correspondiente al usuario con el UID más alto (ordena numéricamente por el campo 3).

# Con sort (ordenar) -t: utilizamos los : como separador, con -k seleccionamos la columna (3 es el UID), -n lo hacemos por números
# Por último filtramos con el tail -n 1 para que nos muestre la última linea que es el mas alto.
sort -t: -k3 -n /etc/passwd | tail -n 1
