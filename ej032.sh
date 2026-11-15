#!/bin/bash
# Trocear la fecha
# A partir de date +%d/%m/%Y, extrae y muestra por separado el día, el mes y el año usando cut.

# Almacenamos la fecha en una variable. Como la fecha esta separada con / indicamos el delimitador con -d/ luego extraemos con -f 1-3

fecha=$(date +%d/%m/%Y)
echo "Día: $(echo "$fecha" | cut -d/ -f1)"
echo "Mes: $(echo "$fecha" | cut -d/ -f2)"
echo "Año: $(echo "$fecha" | cut -d/ -f3)"
