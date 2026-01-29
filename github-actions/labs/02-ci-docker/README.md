# Lab 02: CI com Docker e GHCR 🐳

> **Nível:** Intermediário  
> **Tempo Estimado:** 30 minutos  
> **Foco:** Docker Build, Secrets Automáticos (`GITHUB_TOKEN`) e Container Registry.

---

## 1. 📖 Cenário

Sua empresa quer agilidade. Não dá para esperar um humano rodar `docker build` e `docker push` toda vez que sai uma versão nova.
Você vai configurar um pipeline que faz isso automaticamente e publica a imagem no **GitHub Container Registry (GHCR)**.

---

## 2. ⚙️ Pré-requisitos

*   O mesmo repositório do Lab 01 (ou um novo).
*   Os arquivos `app.py` e `Dockerfile` (já fornecidos nesta pasta).

---

## 3. 🚀 Passo a Passo

### Passo 1: O Código da Aplicação
Copie os arquivos `app.py` e `Dockerfile` desta pasta para a raiz do seu repositório local.

### Passo 2: O Workflow de Publicação
Crie o arquivo `.github/workflows/docker-publish.yml`:

```yaml
name: Docker Publish

on:
  push:
    branches: [ "main" ]

env:
  REGISTRY: ghcr.io
  IMAGE_NAME: ${{ github.repository }}

jobs:
  build-and-push:
    runs-on: ubuntu-latest
    permissions:
      contents: read
      packages: write  # Permissão para escrever no GHCR

    steps:
      - name: Checkout
        uses: actions/checkout@v3

      - name: Log in to the Container registry
        uses: docker/login-action@v2
        with:
          registry: ${{ env.REGISTRY }}
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}
          # GITHUB_TOKEN é uma senha temporária criada automaticamente pelo GitHub!

      - name: Build and push Docker image
        uses: docker/build-push-action@v4
        with:
          context: .
          push: true
          tags: ${{ env.REGISTRY }}/${{ env.IMAGE_NAME }}:latest
```

### Passo 3: Comitar e Subir
```bash
git add .
git commit -m "Adicionando pipeline Docker"
git push
```

### Passo 4: Verificando o Resultado
1.  Vá na aba **Actions** e veja o build rodando.
2.  Quando terminar (verde), vá para a página inicial do seu repositório.
3.  Olhe na coluna da direita (ou na aba "Packages"). Você verá um novo pacote listado!
4.  Essa é sua imagem Docker, pronta para ser baixada por qualquer um (se o repo for público) ou pelo seu time (se for privado).

---

## 4. ✅ Checklist de Entrega

- [ ] Pipeline executado com sucesso (Verde).
- [ ] Entender que o `GITHUB_TOKEN` evitou que você precisasse criar senhas manuais.
- [ ] Encontrar a imagem publicada na aba "Packages" do GitHub.

---

## 5. 🧠 Desafio Extra

Adicione uma estratégia de tags dinâmicas. Em vez de apenas `latest`, configure o workflow para usar o hash do commit (`sha`) como tag da imagem. Assim você terá histórico de versões (ex: `minha-imagem:a1b2c3d`).
