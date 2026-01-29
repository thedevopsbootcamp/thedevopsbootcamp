#! /bin/bash

minha_funcao() {
    local var_local="Visível apenas nesta função"
    echo $var_local
}
minha_funcao
echo $var_local  # Não será exibido
