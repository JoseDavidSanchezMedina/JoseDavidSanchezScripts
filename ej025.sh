#!/bin/bash
# Duplicados
# A partir de un fichero de nombres (créalo en el script), muéstralo ordenado alfabéticamente y sin duplicados.

# Con cat << EOF creamos un fichero temporal con el nombre "nombres.txt", al final también ponemos EOF para decirle que hasta aqui se guarda.
# Con sort ordenamos y el -u se encarga de que no haya duplicados
cat << EOF > nombres.txt
Juan
Ana
Carlos
Pedro
Juan
Ana
Lucía
Carlos
Marta
EOF

sort -u nombres.txt
