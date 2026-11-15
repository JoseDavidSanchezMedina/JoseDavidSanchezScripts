#!/bin/bash
# Mi IP
# Muestra únicamente la dirección IP principal de la máquina filtrando la salida de ip a (o hostname -I).

# Con hostname devolvemoslas direcciones IP separadas por espacio. Como la primera es la principal (suele) extraems con awk $1 para el primer valor
hostname -I | awk '{print $1}'
