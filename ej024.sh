#!/bin/bash
# Filtrando con grep
# Muestra los usuarios de /etc/passwd que utilizan bash como shell, y cuántos son.

# Con grep "/bash$" se buscan las lineas que terminan en bash (el $ se asegura que sea el final de la linea) luego con el cut extraemos los nombres.
# Con grep -c contamos las coincidencias sin bucles.

echo "Usuarios con bash:"
grep "/bash$" /etc/passwd | cut -d: -f1
echo -n "Total: "
grep -c "/bash$" /etc/passwd
