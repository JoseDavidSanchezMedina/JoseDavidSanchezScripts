#!/bin/bash
# Contador wc
# Pide el nombre de un fichero y muestra por separado su número de líneas, de palabras y de caracteres.


# Pedimos el nombre del fichero con read -p,  con wc -l mostramos el número de lineas, con -w palabras y con -m caracteres.
# Con < redirigimos el contenido para procesarlo sin mostrar el nombre del archivo.

read -p "Introduce el nombre del fichero: " fichero
echo "Líneas: $(wc -l < "$fichero")"
echo "Palabras: $(wc -w < "$fichero")"
echo "Caracteres: $(wc -m < "$fichero")"
