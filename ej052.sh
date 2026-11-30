#!/bin/bash
# Día de la semana (case)
# Pide un número del 1 al 7 y muestra el día de la semana correspondiente usando case, con opción por defecto para valores no válidos.


#Solicitamos un número al usuario entre el 1 y el 7 y lo guardamos en la variable dia.
#Con un case comparamos el valor de la variable dia con las opciones, según el número que haya marcado el usuario pues se nos mostrará el dia de la semana.
#Para que el usuario introduzca si o si un valor entre el 1 y el 7 añadimos la opcion por defecto *

read -p "Introduce un número del 1 al 7: " dia

case "$dia" in
    1) echo "Lunes" ;;
    2) echo "Martes" ;;
    3) echo "Miércoles" ;;
    4) echo "Jueves" ;;
    5) echo "Viernes" ;;
    6) echo "Sábado" ;;
    7) echo "Domingo" ;;
    *) echo "Introduce un número entre 1 y 7." >&2 ;;
esac
