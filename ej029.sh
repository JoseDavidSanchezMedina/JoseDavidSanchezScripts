#!/bin/bash
# Top de memoria
# Muestra los 5 procesos que más memoria consumen: usuario, PID y %MEM, usando ps aux, sort y awk.

#Con ps aux --srot=-%mem listamos los procesos que mas consumen memoria (mayor a menor), con awk filtramos las columnas con el $
# 1 ,2 y 4 equivalen a lo pedido. Con head mostramos los 5 primeros (6 para mostrar la cabecera)
ps aux --sort=-%mem | awk '{print $1 "\t" $2 "\t" $4}' | head -n 6
