# Lab 03: Storage e Configuração 💾

> **Nível:** Intermediário  
> **Tempo Estimado:** 25 minutos  
> **Foco:** ConfigMap, Secrets e Persistent Volumes (PVC).

---

## 1. 📖 Cenário

1.  Você quer mudar a página inicial do Nginx (`index.html`) sem precisar criar uma nova imagem Docker.
2.  Você precisa que os dados gravados pelo site não sumam se o Pod reiniciar.

---

## 2. 🚀 Passo a Passo

### Passo 1: ConfigMap (Injetando Arquivos)
Vamos criar um ConfigMap com nosso HTML customizado.

```bash
cat <<EOF > index.html
<html><h1>Ola Mundo do ConfigMap!</h1></html>
EOF

kubectl create configmap meu-html --from-file=index.html
```

### Passo 2: Persistent Volume Claim (Pedindo Disco)
Vamos pedir 1GB de disco para o cluster.

```bash
cat <<EOF | kubectl apply -f -
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: meu-disco
spec:
  accessModes:
    - ReadWriteOnce
  resources:
    requests:
      storage: 1Gi
EOF
```

### Passo 3: O Pod Frankenstein
Vamos montar tudo isso em um Pod:
1.  O HTML vai substituir o `/usr/share/nginx/html`.
2.  O Disco vai ser montado em `/dados`.

```bash
cat <<EOF | kubectl apply -f -
apiVersion: v1
kind: Pod
metadata:
  name: pod-storage
spec:
  containers:
  - name: nginx
    image: nginx:alpine
    volumeMounts:
    - name: html-volume
      mountPath: /usr/share/nginx/html
    - name: dados-volume
      mountPath: /dados
  volumes:
  - name: html-volume
    configMap:
      name: meu-html
  - name: dados-volume
    persistentVolumeClaim:
      claimName: meu-disco
EOF
```

### Passo 4: Verificando
1.  **ConfigMap:** Faça port-forward e veja se a página mudou.
    ```bash
    kubectl port-forward pod-storage 8080:80
    # Acesse localhost:8080
    ```

2.  **Persistência:** Grave um arquivo no disco.
    ```bash
    kubectl exec pod-storage -- touch /dados/arquivo-importante.txt
    ```

3.  **Teste de Fogo:** Delete o pod e recrie (use o mesmo YAML).
    ```bash
    kubectl delete pod pod-storage
    kubectl apply -f (arquivo anterior)
    ```

4.  Verifique se o arquivo ainda existe:
    ```bash
    kubectl exec pod-storage -- ls /dados/
    ```
    *Se o arquivo estiver lá, parabéns! Você tem persistência.*

---

## 3. ✅ Checklist de Entrega

- [ ] Substituir o `index.html` usando ConfigMap.
- [ ] Criar um PVC e montá-lo.
- [ ] Comprovar que os dados sobrevivem à recriação do Pod.
