#!/bin/bash
# Mayúsculas con tr
# Pide una frase por teclado y muéstrala en mayúsculas y después sin espacios.

# Almacenamos una frase en la variable frase.
# Con tr a-z y A-Z convertimos las minusculas en mayúsculas, con tr -d ' ' eliminamos el espacio.
read -p "Escribe una frase: " frase
echo "$frase" | tr 'a-z' 'A-Z'
echo "$frase" | tr -d ' '
