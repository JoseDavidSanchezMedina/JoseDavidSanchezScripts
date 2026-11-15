#!/bin/bash
# Líneas concretas
# Muestra únicamente las líneas 5 a 10 de /etc/passwd (hazlo de dos formas: head+tail y sed -n).

# Con head seleccionamos las 10 primeras y luego extraemos con tail -6 para mostrar del 5 al 10. 
echo "Con head y tail"
head -n 10 /etc/passwd | tail -n 6

# Con sed -n silenciamos la impresión para que no nos muestre todo, 5,10p es el rango de lineas que imprimira (p)
echo "Con sed"
sed -n '5,10p' /etc/passwd
