#!/bin/bash
# Calificaciones
# Pide una nota de 0 a 10 y muestra la calificación: insuficiente, suficiente, bien, notable o sobresaliente. Controla que la nota sea válida.


# Solicitamos al usuario la nota y lo almacenamos en la variable nota.
# Primero nos aseguramos que el numero sea entero
# Con el if y los operadores vamos imprimiendo por pantalla la calificación según el valor de la variable.
# Si el número no esta entre 0 y 10 mostraremos que no es válida.
read -p "Introduce una nota (0 a 10): " nota

if [[ ! "$nota" =~ ^[0-9]+$ ]]; then
	echo "Error: Debes introducir un número entero"
    exit 1
fi

if [[ "$nota" -ge 0 && "$nota" -lt 5 ]]; then
    echo "Insuficiente"
elif [[ "$nota" -ge 5 && "$nota" -lt 6 ]]; then
    echo "Suficiente"
elif [[ "$nota" -ge 6 && "$nota" -lt 7 ]]; then
    echo "Bien"
elif [[ "$nota" -ge 7 && "$nota" -lt 9 ]]; then
    echo "Notable"
elif [[ "$nota" -ge 9 && "$nota" -le 10 ]]; then
    echo "Sobresaliente"
else
    echo "Error: Nota no válida. Debe ser un número entre 0 y 10."
fi
