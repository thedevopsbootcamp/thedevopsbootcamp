# Lab 01: Meu Primeiro Pipeline 🤖

> **Nível:** Iniciante  
> **Tempo Estimado:** 20 minutos  
> **Foco:** Estrutura de pastas, Sintaxe YAML e Interface do GitHub.

---

## 1. 📖 Cenário

Você quer começar a automatizar tarefas. Antes de tentar algo complexo como um deploy, você precisa garantir que sabe como "acordar" o robô do GitHub Actions.
Sua missão é criar um workflow simples que dispara a cada `push`, imprime uma mensagem e lista os arquivos do repositório.

---

## 2. ⚙️ Pré-requisitos

*   Uma conta no GitHub.
*   Git instalado e configurado localmente.
*   Um repositório vazio (novo) no GitHub para testes.

---

## 3. 🚀 Passo a Passo

### Passo 1: Preparando o Repositório
Crie uma pasta local para seu projeto e inicie o git (ou clone seu repo novo).

```bash
mkdir meu-lab-actions
cd meu-lab-actions
git init
```

### Passo 2: A Pasta Mágica
O GitHub só reconhece workflows se eles estiverem no lugar certo.

```bash
mkdir -p .github/workflows
```

### Passo 3: Criando o Workflow
Crie um arquivo chamado `.github/workflows/ola-mundo.yml` com o seguinte conteúdo:

```yaml
name: Ola Mundo

# Quando isso vai rodar?
on: [push]

jobs:
  meu-primeiro-job:
    runs-on: ubuntu-latest  # Servidor Linux do GitHub
    
    steps:
      - name: Checkout do código
        uses: actions/checkout@v3
      
      - name: Dizer Oi
        run: echo "Olá! O workflow foi disparado por um push."
        
      - name: Verificar arquivos
        run: ls -la
        
      - name: Informações do Sistema
        run: |
          echo "Rodando no sistema:"
          uname -a
          node -v
```

### Passo 4: Push para o GitHub
Adicione, comite e suba os arquivos.

```bash
git add .
git commit -m "Adicionando workflow"
git branch -M main
git remote add origin https://github.com/SEU_USUARIO/SEU_REPO.git
git push -u origin main
```

### Passo 5: A Hora da Verdade
1.  Abra seu repositório no navegador.
2.  Clique na aba **Actions**.
3.  Você deve ver um workflow listado (provavelmente com uma bolinha amarela rodando ou verde de sucesso).
4.  Clique nele, depois clique no job `meu-primeiro-job` e expanda os passos para ver os logs (o `echo` que você criou).

---

## 4. ✅ Checklist de Entrega

- [ ] Ver o check ✅ verde na aba Actions.
- [ ] Encontrar a mensagem "Olá!" nos logs do GitHub.
- [ ] Entender que sem a pasta `.github/workflows`, nada funciona.

---

## 5. 🧠 Desafio Extra

Adicione um segundo passo que falhe propositalmente (ex: `run: exit 1`). Faça o push e veja como o GitHub avisa sobre o erro (email e ícone vermelho ❌).
