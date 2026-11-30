#!/bin/bash
# Mini calculadora (case)
# Pide dos números y una operación (+, -, x, /) y resuélvela con case, controlando la división por cero.


#Solicitamos al usuario dos numeros y la operación que quiera realizar y se alamacenará en sus respectivas variables.
#Con la variable de la operación iremos comparando con lo establecido en el case para realizar una u otra.
#En el caso de la división introducimos un if para comprobar que no se pueda dividir entre 0

read -p "Introduce el primer número: " num1
read -p "Introduce el segundo número: " num2
read -p "Introduce la operación (+, -, x, /): " op

case "$op" in
    +)
        echo "Resultado: $((num1 + num2))"
        ;;
    -)
        echo "Resultado: $((num1 - num2))"
        ;;
    x|X)
        echo "Resultado: $((num1 * num2))"
        ;;
    /)
        if [[ "$num2" -eq 0 ]]; then
            echo "No se puede dividir entre cero." >&2
            exit 1
        fi
        echo "Resultado: $((num1 / num2))"
        ;;
    *)
        echo "Operación '$op' no válida. Usa +, -, x o /." >&2
        exit 1
        ;;
esac
