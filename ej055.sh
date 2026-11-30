#!/bin/bash
# ¿Servicio activo?
# Recibe el nombre de un servicio y comprueba con systemctl is-active si está activo, mostrando un mensaje distinto en cada caso.


#Solicitamos al usuario el nombre de servicio y lo almacenamos en la variable servicio.
#Con el if -z comprobamos que la variable no este vacia.
#Luego ejecutamos el systemctl is-active para comprobar el servicio y esto se almacenará dentro de laa variable estado.
#La variable estado se encargará de comparar el resultado con lo que esta definido en la estructura case y dará un resultado u otro.
read -p "Introduce el nombre del servicio: " servicio

if [[ -z "$servicio" ]]; then
    echo "Debes indicar el nombre de un servicio." >&2
    exit 1
fi

estado=$(systemctl is-active "$servicio" 2>/dev/null)
#estado="unknown"
case "$estado" in
    active)
        echo "El servicio '$servicio' está activo."
        ;;
    inactive)
        echo "El servicio '$servicio' está inactivo."
        ;;
    failed)
        echo "El servicio '$servicio' ha fallado."
        ;;
    *)
        echo "El servicio '$servicio' no está activo o su estado es: ${estado:-desconocido}."
        ;;
esac
