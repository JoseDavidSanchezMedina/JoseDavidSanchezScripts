#!/bin/bash
# Usuario y shell con awk
# Muestra el nombre de usuario y su shell separados por una tabulación, utilizando awk -F:.

# Con awk filtramos, -F: Divide cada linea usando :, $1 y $7 corresponde a las columnas y el \t es el espacio de tabbulación. 
awk -F: '{print $1 "\t" $7}' /etc/passwd
