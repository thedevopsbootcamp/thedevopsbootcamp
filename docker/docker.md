# Módulo: Docker e Containers 🐳

Bem-vindo ao módulo de Docker! Aqui você aprenderá não apenas a "rodar containers", mas a construir imagens seguras, otimizadas e prontas para produção.

---

## 1. Fundamentos: O que é Docker?

Docker é uma plataforma que permite empacotar uma aplicação e todas as suas dependências em uma unidade padronizada chamada **Container**.

### 💡 Analogia: O Contêiner de Carga
Antes do contêiner de transporte (aquele de metal dos navios), transportar mercadorias era um caos. Sacos de café, barris de vinho e caixas de ferramentas eram empilhados de qualquer jeito.
O Docker fez o mesmo pelo software: não importa se é Python, Java ou Node.js, tudo roda dentro de um "container" padrão que funciona igual no meu laptop, no servidor de teste e na nuvem.

### Containers vs Máquinas Virtuais (VMs)

| Característica | Máquinas Virtuais 🐢 | Containers 🐇 |
| :--- | :--- | :--- |
| **Arquitetura** | Possui um SO completo (Kernel próprio) | Compartilha o Kernel do Host |
| **Tamanho** | Gigabytes (GBs) | Megabytes (MBs) |
| **Boot** | Minutos | Milissegundos |
| **Isolamento** | Forte (Hardware virtualizado) | Processos (Namespaces/Cgroups) |

---

## 2. Comandos Essenciais (Cheatsheet)

### Ciclo de Vida do Container
*   `docker run -d -p 80:80 nginx`: Baixa a imagem e roda em background (`-d`), mapeando a porta 80.
*   `docker ps`: Lista containers rodando.
*   `docker stop <id>`: Para o container graciosamente.
*   `docker rm <id>`: Remove o container (use `-f` para forçar).
*   `docker logs -f <id>`: Vê os logs em tempo real.
*   `docker exec -it <id> sh`: Entra no terminal do container.

### Gerenciamento de Imagens
*   `docker build -t meu-app:v1 .`: Constrói uma imagem a partir do Dockerfile.
*   `docker images`: Lista imagens locais.
*   `docker rmi <id>`: Remove uma imagem.
*   `docker scan <imagem>`: Busca vulnerabilidades (via Snyk/Trivy).

---

## 3. Dockerfiles e Melhores Práticas

O `Dockerfile` é a receita do bolo. É aqui que definimos como nossa imagem será construída.

### Estrutura Básica
```dockerfile
FROM python:3.9-slim      # Imagem base (prefira alpine ou slim)
WORKDIR /app              # Diretório de trabalho
COPY requirements.txt .   # Copia dependências primeiro (Cache!)
RUN pip install -r requirements.txt
COPY . .                  # Copia o código depois
CMD ["python", "app.py"]  # Comando de entrada
```

### 🚀 Multistage Builds (Otimização Extrema)
Técnica vital para reduzir o tamanho da imagem. Você usa uma imagem "gorda" para compilar e uma "magra" para rodar.

```dockerfile
# Estágio 1: Builder (Tem compiladores, headers, etc)
FROM golang:1.19 AS builder
WORKDIR /app
COPY . .
RUN go build -o meu-app main.go

# Estágio 2: Runner (Só tem o binário)
FROM alpine:latest
WORKDIR /root/
COPY --from=builder /app/meu-app .
CMD ["./meu-app"]
```
*Resultado: Uma imagem de 10MB em vez de 800MB.*

### BuildKit
O motor moderno de build do Docker. Ative sempre para builds paralelos e cache inteligente.
`export DOCKER_BUILDKIT=1`

---

## 4. Persistência e Rede

### Volumes (Persistência)
Containers são efêmeros. Se morrerem, os dados somem. Para salvar dados (ex: banco de dados), usamos Volumes.
```bash
docker volume create dados-banco
docker run -v dados-banco:/var/lib/mysql mysql
```

### Networks (Comunicação)
Por padrão, containers podem não se ver pelo nome. Criando uma rede, eles ganham DNS automático.
```bash
docker network create minha-rede
docker run --net minha-rede --name api meu-app
docker run --net minha-rede --name db mysql
# Agora a 'api' pode acessar o banco usando o host 'db'.
```

---

## 5. Orquestração Local com Docker Compose

Para não rodar 10 comandos `docker run` na mão, usamos o `docker-compose.yml`. Ele define a aplicação inteira como código.

```yaml
version: '3.8'
services:
  backend:
    build: .
    ports:
      - "5000:5000"
    depends_on:
      - db
  
  db:
    image: postgres:13
    volumes:
      - pgdata:/var/lib/postgresql/data

volumes:
  pgdata:
```
Comandos: `docker-compose up -d` (sobe tudo) e `docker-compose down` (destrói tudo).

---

## 6. Segurança (Hardening) 🛡️

Segurança não é opcional.

1.  **Não use Root:** Crie um usuário no Dockerfile (`RUN useradd appuser`) e use `USER appuser`.
2.  **Imagens Mínimas:** Use Distroless ou Alpine. Menos OS = Menos vulnerabilidades.
3.  **Assinatura (Cosign):** Garanta que a imagem que está rodando é a que você construiu.
    ```bash
    cosign sign --key cosign.key minha-imagem:v1
    ```
4.  **Scanning:** Use `trivy image minha-imagem` no seu CI/CD para bloquear deploys com CVEs críticas.

---

## 7. Deep Dive: Layers e Copy-on-Write

Uma imagem Docker é como uma pilha de panquecas (camadas).
*   **Read-Only:** Todas as camadas da imagem são somente leitura.
*   **Read-Write:** Quando o container roda, o Docker adiciona uma camada fina de escrita no topo.
*   **Copy-on-Write (CoW):** Se você edita um arquivo que está numa camada inferior, o Docker o copia para a camada superior antes de editar.

Isso economiza disco. Se 10 containers usam `ubuntu` como base, o `ubuntu` é armazenado apenas uma vez no disco.

---

## 8. Laboratórios Práticos

A teoria é importante, mas a prática é essencial. Acesse a pasta `/labs` para:

1.  **[Lab 01: Docker Fundamentals](./labs/docker/)**
    *   Criar Dockerfiles otimizados (Multistage).
    *   Assinar imagens com Cosign.
    *   Escanear vulnerabilidades.

Boa sorte! 🐳
