# Lab: Otimização e Segurança de Imagens Docker 🐳

> **Nível:** Intermediário  
> **Tempo Estimado:** 45 minutos  
> **Foco:** Multistage Builds, Segurança (Cosign) e Docker Internals.

---

## 1. 📖 Cenário Real

O time de desenvolvimento entregou uma nova API em Python. O código funciona, mas a imagem Docker gerada tem **800MB** e roda com usuário **root**.
Isso é inaceitável para produção. Custa caro armazenar, demora para baixar (pull) e é inseguro.

**Sua Missão:**
1.  Reduzir o tamanho da imagem drasticamente (meta: < 200MB).
2.  Garantir a autenticidade da imagem assinando-a digitalmente.
3.  Provar tecnicamente que containers diferentes compartilham a mesma imagem base (economia de disco).

---

## 2. ⚙️ Pré-requisitos

*   Docker instalado.
*   `make` (opcional, mas recomendado).
*   `cosign` instalado (para a parte de segurança).
*   `jq` (para formatar saídas JSON).

---

## 3. 🚀 Passo a Passo

### Passo 1: O Problema (Imagem Gigante)
Entre no diretório do projeto e construa a imagem da forma "ingênua" (sem otimização).

```bash
cd docker/labs/docker/docker-python-demo

# Build sem multistage
docker build -t fastapi-bad -f Dockerfile-no-multistage .
```

Verifique o tamanho:
```bash
docker images | grep fastapi-bad
# Spoiler: Deve estar enorme (> 500MB).
```

### Passo 2: A Solução (Multistage Build)
Agora, vamos usar a técnica de **Multistage Build**. Usaremos uma imagem para instalar as dependências e outra (alpine/slim) apenas para rodar o app.

Analise o `Dockerfile-multistage` para entender a mágica e então construa:

```bash
docker build -t fastapi-good -f Dockerfile-multistage .
```

Compare os tamanhos:
```bash
docker images | grep fastapi
```
*Você deve ver uma redução drástica (geralmente 10x menor).*

### Passo 3: Segurança (Assinatura de Imagens)
Como garantir que a imagem que vai para produção é a que você construiu? Assinando-a.

1.  Gere um par de chaves (Privada/Pública):
    ```bash
    cosign generate-key-pair
    # Digite uma senha para proteger sua chave privada.
    ```

2.  Assine a imagem (Simulando um Registry local ou use o seu DockerHub):
    *Nota: Para assinar, a imagem geralmente precisa estar em um Registry. Vamos simular o processo ou usar uma tag local se o cosign permitir na sua versão, caso contrário, faça push para seu DockerHub.*

    ```bash
    # Exemplo com DockerHub (substitua SEU_USUARIO)
    docker tag fastapi-good SEU_USUARIO/fastapi-good:v1
    docker push SEU_USUARIO/fastapi-good:v1
    
    cosign sign --key cosign.key SEU_USUARIO/fastapi-good:v1
    ```

3.  Verifique a assinatura:
    ```bash
    cosign verify --key cosign.pub SEU_USUARIO/fastapi-good:v1
    ```
    *Se a verificação passar, você tem certeza matemática da origem da imagem.*

---

## 4. 🧠 Deep Dive: Layers e Copy-on-Write

Vamos provar que o Docker economiza disco compartilhando camadas.

1.  Baixe uma imagem base e crie dois containers:
    ```bash
    docker run -dit --name container1 ubuntu:latest bash
    docker run -dit --name container2 ubuntu:latest bash
    ```

2.  Inspecione as camadas (`GraphDriver`):
    ```bash
    docker inspect --format='{{json .GraphDriver.Data}}' container1 | jq
    docker inspect --format='{{json .GraphDriver.Data}}' container2 | jq
    ```
    *Observe que o `LowerDir` (camadas de leitura) é IDÊNTICO nos dois. Eles compartilham os mesmos arquivos do OS.*

3.  Crie um arquivo no Container 1:
    ```bash
    docker exec container1 touch /root/arquivo-secreto.txt
    ```

4.  Verifique se apareceu no Container 2:
    ```bash
    docker exec container2 ls /root/
    ```
    *Não apareceu! Por quê? Porque o Docker criou uma camada de escrita (`UpperDir`) exclusiva para o Container 1.*

---

## 5. ✅ Checklist de Entrega

- [ ] Imagem otimizada com tamanho menor que 200MB.
- [ ] Dockerfile Multistage funcional.
- [ ] Entendimento prático de LowerDir vs UpperDir.

---

## 6. 🧹 Cleanup

```bash
docker rm -f container1 container2
docker rmi fastapi-bad fastapi-good
make clean # Se estiver usando o Makefile
```
