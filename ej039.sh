#!/bin/bash
# Mis procesos
# Muestra los procesos del usuario actual mostrando solo PID y comando, ordenados por PID.

# Con ps mostramos los procesos, -u $USER para mostrar los del usuario actua, -o para filtrar la columnas pedidas y ordenamos por pid con sort.
ps -u "$USER" -o pid,comm --sort=pid
