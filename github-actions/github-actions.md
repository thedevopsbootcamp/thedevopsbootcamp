# Módulo: GitHub Actions (CI/CD) 🚀

Bem-vindo ao módulo de Automação com GitHub Actions! Aqui você aprenderá a construir esteiras de CI/CD (Integração e Entrega Contínuas) diretamente no seu repositório.

---

## 1. O que é CI/CD?

*   **CI (Continuous Integration):** A prática de integrar código frequentemente (várias vezes ao dia). Cada integração é verificada por builds e testes automatizados para detectar erros o mais rápido possível.
*   **CD (Continuous Delivery/Deployment):** A prática de automatizar a entrega do software para ambientes de infraestrutura (Dev, Staging, Prod).

---

## 2. O que é GitHub Actions?

É a ferramenta de automação nativa do GitHub. Com ela, você pode automatizar fluxos de trabalho (workflows) baseados em eventos do repositório (ex: um `push`, um `pull request`, ou um horário agendado).

### Componentes Principais

1.  **Workflow:** O processo automatizado configurável (o arquivo `.yaml`).
2.  **Event:** O gatilho que inicia o workflow (ex: `on: push`).
3.  **Job:** Um conjunto de passos que executam no mesmo runner. Jobs rodam em paralelo por padrão.
4.  **Step:** Uma tarefa individual dentro de um job (pode ser um comando shell ou uma Action).
5.  **Action:** Um comando customizado e reutilizável (ex: `actions/checkout` para baixar o código).
6.  **Runner:** O servidor que executa o workflow (pode ser hospedado pelo GitHub ou Self-Hosted).

---

## 3. Estrutura de um Workflow

Os arquivos ficam obrigatóriamente em `.github/workflows/`.

```yaml
name: Meu Primeiro CI

on: [push]  # Gatilho

jobs:
  build-e-test:
    runs-on: ubuntu-latest  # Onde vai rodar?
    
    steps:
      - name: Baixar código
        uses: actions/checkout@v3
      
      - name: Instalar Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
          
      - name: Instalar dependências
        run: npm install
        
      - name: Rodar Testes
        run: npm test
```

---

## 4. Variáveis e Secrets

Nunca coloque senhas no código! Use **Secrets**.

*   **Criando:** Settings > Secrets and variables > Actions.
*   **Usando:** `${{ secrets.MINHA_SENHA }}`.

Também existem variáveis de ambiente (`env`) e variáveis de contexto (`${{ github.sha }}`).

---

## 5. Matriz de Execução (Matrix Strategy)

Quer testar em múltiplas versões ao mesmo tempo?

```yaml
jobs:
  test:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        node-version: [14, 16, 18]
    steps:
      - uses: actions/setup-node@v3
        with:
          node-version: ${{ matrix.node-version }}
```
Isso criará 3 jobs paralelos, um para cada versão.

---

## 6. Laboratórios Práticos

Vamos automatizar!

1.  **[Lab 01: Pipeline Hello World](./labs/01-pipeline-basico/)**
    *   Entendendo a sintaxe YAML.
    *   Usando Actions da comunidade.
2.  **[Lab 02: CI com Docker](./labs/02-ci-docker/)**
    *   Build de imagem Docker.
    *   Login seguro em Registry.
    *   Push automatizado.

---

## Recapitulação

*   **GitHub Actions** automatiza tarefas baseado em eventos.
*   **Workflows** são arquivos YAML em `.github/workflows`.
*   **Jobs** rodam em paralelo; **Steps** rodam em sequência.
*   Use **Secrets** para proteger dados sensíveis.
