#! /bin/bash

nome="Linux"
echo "Bem-vindo ao $nome"
A saída será Bem-vindo ao Linux.
Usando Variáveis de Ambiente:

export VAR_GLOBAL="Visível em subshells"
bash -c 'echo $VAR_GLOBAL'
