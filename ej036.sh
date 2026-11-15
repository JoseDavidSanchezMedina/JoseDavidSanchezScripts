#!/bin/bash
# Informe con tee
# Genera un informe con el nombre de la máquina, la lista de usuarios humanos y su total, mostrándolo por pantalla y guardándolo a la vez en informe.txt con tee.

# Con {} agrupamos los bloques de texto y comandos para luego pasarlo todo al fichero
# Con awf -F: dividimos las lineas usando elos : como delimitador, en este caso escogemos la tercera columna que corresponde a los UID
# Luego definimos una expresión donde si es igual o mayor que 1000 y menor que 65534 imprimimos los nombres de usuario.
# Por último contamos las lineas con wc -l

{
    echo "Máquina: $(hostname)"
    echo "Usuarios humanos:"
    awk -F: '$3 >= 1000 && $3 < 65534 {print $1}' /etc/passwd
    echo -n "Total: "
    awk -F: '$3 >= 1000 && $3 < 65534 {print $1}' /etc/passwd | wc -l
} | tee informe.txt
