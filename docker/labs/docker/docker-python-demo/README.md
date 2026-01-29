# Construção e Segurança de Imagens Docker

## demo 01: multistage

### sanitiza o ambiente
```bash
make clean
```

### lista as imagens docker
```bash
docker image ls
```

### faz o build sem multistage
```bash
make build-no-multistage
```

### lista as imagens docker
```bash
docker image ls
```

### faz o build com multistage

```bash
make build-multistage
```

### lista as imagens docker
```bash
docker image ls
```

## demo 02: assinatura de imagens

### Passo 01: build & push
```bash
docker build -t fastapi-demo -f Dockerfile-multistage .
docker tag fastapi-demo rmnobarra/fastapi-demo:latest
docker push rmnobarra/fastapi-demo:latest
```

### Passo 02: Gerar par de chaves com o cosign
```bash
cosign generate-key-pair
```

### Passo 03: Assinar a imagem
```bash
cosign sign --key cosign.key rmnobarra/fastapi-demo:latest
```

### Passo 04: Verificar a Assinatura Usando Cosign via Docker
```bash
cosign verify --key cosign.pub rmnobarra/fastapi-demo:latest
```

# docker layers

Verificar a estrutura da imagem

```bash
docker image inspect fastapi-demo
```

Verificar o tamanho das camadas da imagem

```bash
docker history fastapi-demo
```

# copy on write

Ótima ideia! Vamos criar um exemplo detalhado onde **dois containers compartilham a mesma imagem no Docker host** e visualizar como isso funciona com o **Copy-on-Write (CoW)**.

---

## **🔹 Cenário**
Vamos usar a imagem oficial do Ubuntu (`ubuntu:latest`) e criar **dois containers diferentes** (`container1` e `container2`) a partir dela.  
Ambos compartilharão as mesmas camadas da imagem base.  
Se um container modificar um arquivo, essa mudança **não afetará o outro**, pois cada um tem sua própria camada de escrita (`UpperDir`).

---

## **📌 Passo 1: Criar a Imagem Base**
Antes de rodarmos os containers, vamos baixar a imagem `ubuntu:latest`:

```sh
docker pull ubuntu:latest
```

Agora podemos ver as camadas dessa imagem:
```sh
docker history ubuntu:latest
```

---

## **📌 Passo 2: Criar Dois Containers a Partir da Mesma Imagem**
Criamos dois containers **a partir da mesma imagem**:

```sh
docker run -dit --name container1 ubuntu:latest bash
docker run -dit --name container2 ubuntu:latest bash
```

Agora listamos os containers em execução:
```sh
docker ps
```
💡 Ambos os containers usam a **mesma imagem base**, então eles compartilham suas camadas imutáveis (`LowerDir`).

---

## **📌 Passo 3: Verificar as Camadas Compartilhadas**
Vamos inspecionar os containers e ver suas camadas no sistema de arquivos:

```sh
docker inspect --format='{{json .GraphDriver.Data}}' container1 | jq
docker inspect --format='{{json .GraphDriver.Data}}' container2 | jq
```
💡 Você verá que ambos compartilham o **mesmo `LowerDir`**, mas possuem `UpperDir` diferentes!

Agora listamos os arquivos dentro da camada de escrita (`UpperDir`):

```sh
sudo ls -la /var/lib/docker/overlay2/$(docker inspect --format='{{.GraphDriver.Data.UpperDir}}' container1)
sudo ls -la /var/lib/docker/overlay2/$(docker inspect --format='{{.GraphDriver.Data.UpperDir}}' container2)
```
➡️ Nesse momento, ambos os `UpperDir` estarão vazios, pois nada foi modificado ainda.

🔹 LowerDir → Contém as camadas somente leitura da imagem base.
🔹 UpperDir → Camada de escrita do container, onde todas as modificações são salvas.
🔹 WorkDir → Diretório auxiliar usado internamente pelo OverlayFS para operações temporárias.
🔹 MergedDir → O ponto de montagem final, onde LowerDir + UpperDir são combinados.
🔹 O OverlayFS (Overlay Filesystem) é um driver de armazenamento usado pelo Docker para implementar Copy-on-Write (CoW) de forma eficiente. Ele permite que múltiplos containers compartilhem a mesma imagem base, economizando espaço e melhorando o desempenho.


---

## **📌 Passo 4: Modificar um Arquivo em `container1` e Ver as Diferenças**
Agora vamos modificar um arquivo dentro do `container1`:

```sh
docker exec container1 bash -c "echo 'Modificado no container1' > /root/teste.txt"
```

Agora verificamos se a alteração está na camada de escrita (`UpperDir`) do `container1`:

```sh
sudo ls -la $(docker inspect --format='{{.GraphDriver.Data.UpperDir}}' container1)/root/
```

➡️ Você verá que `teste.txt` **existe no `UpperDir` de `container1`**, mas **não no `UpperDir` de `container2`**.

Agora verificamos se `container2` consegue ver essa modificação:

```sh
docker exec container2 ls -la /root/
```
🚀 **O arquivo NÃO aparece no `container2`!** Isso prova que cada container tem sua própria camada de escrita (`UpperDir`), mesmo compartilhando a imagem base.

---

## **📌 Passo 5: Confirmar que a Imagem Base Permanece Inalterada**
Para garantir que **a imagem base não foi modificada**, criamos um novo container (`container3`) a partir dela:

```sh
docker run -dit --name container3 ubuntu:latest bash
```

Agora verificamos se `container3` contém o arquivo `teste.txt`:

```sh
docker exec container3 ls -la /root/
```

➡️ **O arquivo `teste.txt` NÃO está presente!**  
Isso confirma que a modificação feita em `container1` **não afetou a imagem base**, e cada container tem sua própria camada de escrita.

---

## **📌 Conclusão**
📌 **Containers compartilham camadas da imagem base (`LowerDir`), mas têm camadas de escrita separadas (`UpperDir`).**  
📌 **Modificações feitas em um container não afetam os outros.**  
📌 **A imagem original (`ubuntu:latest`) permanece inalterada.**  
📌 **Cada container adiciona suas próprias mudanças na camada `UpperDir`, economizando espaço.**  