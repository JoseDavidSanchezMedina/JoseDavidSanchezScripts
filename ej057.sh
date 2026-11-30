#!/bin/bash
# Tipo de extensión
# Recibe un nombre de fichero e indica según su extensión si es un texto (.txt), un script (.sh), una imagen (.jpg/.png) o un tipo desconocido.



#Solicitamos al usuario el nombre del fichero.
#Con el if -z nos aseguramos que la varaible no este vacia.
#Lo siguiente que haremos será convertir todas las mayusculas en caso de que las haya en el nombre del fichero y lo alamacenamos en la variable fichero_tipo
#Luego se comparará esta variable con los valores del case y se mostrará según los valores que hemos añadido.

read -p "Introduce el nombre del fichero: " fichero

if [[ -z "$fichero" ]]; then
    echo "Debes indicar el nombre de un fichero." >&2
    exit 1
fi

fichero_tipo="${fichero,,}"

case "$fichero_tipo" in
    *.txt)
        echo "Es un fichero de texto (.txt)."
        ;;
    *.sh)
        echo "Es un script (.sh)."
        ;;
    *.jpg|*.png)
        echo "Es una imagen (.jpg/.png)."
        ;;
    *)
        echo "Tipo desconocido."
        ;;
esac
