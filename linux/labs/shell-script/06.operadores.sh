#!/bin/bash

# Demonstrar o uso de &&
echo "Exemplo 1: Usando && para executar o segundo comando somente se o primeiro for bem-sucedido."
echo "Teste: Criar um arquivo e exibir seu conteúdo."
echo "Comando: touch arquivo_teste && cat arquivo_teste"
echo "Resultado esperado: O arquivo será criado e seu conteúdo (vazio) será exibido."
read -p "Pressione Enter para executar..."
touch arquivo_teste && cat arquivo_teste

echo
echo "Exemplo 2: Usando && com um comando que falha."
echo "Teste: Tentar listar um diretório inexistente e criar um arquivo."
echo "Comando: ls diretorio_inexistente && touch arquivo_novo"
echo "Resultado esperado: O segundo comando NÃO será executado porque o primeiro falhou."
read -p "Pressione Enter para executar..."
ls diretorio_inexistente && touch arquivo_novo

echo
# Demonstrar o uso de ||
echo "Exemplo 3: Usando || para executar o segundo comando somente se o primeiro falhar."
echo "Teste: Listar um diretório inexistente e criar um arquivo."
echo "Comando: ls diretorio_inexistente || touch arquivo_fallback"
echo "Resultado esperado: O segundo comando será executado porque o primeiro falhou."
read -p "Pressione Enter para executar..."
ls diretorio_inexistente || touch arquivo_fallback

echo
echo "Exemplo 4: Usando || com um comando que tem sucesso."
echo "Teste: Criar um arquivo existente e executar outro comando."
echo "Comando: touch arquivo_teste || echo 'Arquivo não criado'"
echo "Resultado esperado: O segundo comando NÃO será executado porque o primeiro teve sucesso."
read -p "Pressione Enter para executar..."
touch arquivo_teste || echo "Arquivo não criado"

# Limpar os arquivos criados no exemplo
rm -f arquivo_teste arquivo_fallback
echo
echo "Todos os testes concluídos. Arquivos temporários removidos."
