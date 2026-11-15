#!/bin/bash
# ¿Existe el usuario?
# Pide un nombre de usuario y comprueba si existe en el sistema (usa id o grep sobre /etc/passwd).


# Solicitamos el nombre de usuario.
# Luego con el if comparamos si el usuario que escribimos tiene un id, si tiene existe sino no existe.
# El &>/dev/null redirigimos la salida y errores para que no nos imprima nada.
read -p "Introduce un nombre de usuario: " usuario

if id "$usuario" &>/dev/null; then
    echo "El usuario '$usuario' sí existe en el sistema."
else
    echo "El usuario '$usuario' no existe."
fi
