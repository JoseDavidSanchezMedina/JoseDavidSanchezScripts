#!/bin/bash
# 27 — Sustituciones con sed
# Crea un fichero con varias líneas que contengan la palabra Windows y sustituye todas sus apariciones por Linux, mostrando el resultado.

# Creamos el archivo temporal.
# sed es un editor de flujo es decir nos permite buscar, insertar, eliminar o modificar un archivo de texto
# La s es para sustituir, el primer valor es lo que buscamos y el segundo por lo que lo queremos cambiar, la g lo hace para todas las lineas
cat << EOF > sistemas.txt
Yo uso Windows en casa.
Windows es un sistema operativo.
Windows Fedora Windows Kali Windows RHEL
EOF

sed 's/Windows/Linux/g' sistemas.txt
