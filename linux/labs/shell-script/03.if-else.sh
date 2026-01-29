#! /bin/bash

read -p "Digite um número: " valor
if [ $valor -gt 10 ]; then
    echo "Maior que 10."
elif [ $valor -eq 10 ]; then
    echo "Igual a 10."
else
    echo "Menor que 10."
fi
