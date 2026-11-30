#!/bin/bash
# Rango de edad
# Pide la edad y comprueba con operadores lógicos si está en edad laboral (entre 16 y 67 incluidos).

#Solicitamos al usuario que introduzca una edad.
#Con el primer if nos aseguramos que laedad introducida sea válida, ponemos ! para invertir la lógica y cuando no sea válida nos muestre el primer echo
#Con el siguiente if nos seguramos gracias a los operadores ge y le que la edad este en el rango solicitado por el ejercicio.


read -p "Introduce tu edad: " edad

if [[ ! "$edad" =~ ^[0-9]+$ ]]; then
    echo "Debes introducir una edad válida." >&2
    exit 1
fi

if [[ "$edad" -ge 16 && "$edad" -le 67 ]]; then
    echo "Tienes $edad años. Estás en edad laboral."
else
    echo "Tienes $edad años. Estás en edad laboral."
fi
