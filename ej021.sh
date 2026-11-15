#!/bin/bash
# Usuarios con cut
# Muestra únicamente los nombres de usuario de /etc/passwd utilizando cut.

#El comando cut corta líneas en columnas, el -d: indica que el separador son los :, con -f1 seleccionamos el primer campo(nombres de usuario)
cut -d: -f1 /etc/passwd
