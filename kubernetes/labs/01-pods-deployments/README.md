# Lab 01: Pods e Deployments 📦

> **Nível:** Iniciante  
> **Tempo Estimado:** 20 minutos  
> **Foco:** Criação de Pods, Deployments e Ciclo de Vida.

---

## 1. 📖 Cenário

Você é responsável por manter o site da empresa no ar. Você precisa garantir que, se um servidor cair, o site continue funcionando. Para isso, usaremos **Deployments** do Kubernetes.

---

## 2. 🚀 Passo a Passo

### Passo 1: O Pod Solitário (Imperativo)
Vamos criar um pod simples usando linha de comando.

```bash
kubectl run meu-pod --image=nginx:alpine
```

Verifique:
```bash
kubectl get pods
# Tente deletar: kubectl delete pod meu-pod
```

### Passo 2: O Deployment (Declarativo)
Pods sozinhos não se curam. Se você deletar, ele morre. Vamos usar um Deployment.

Crie o arquivo `deploy.yaml`:
```bash
cat <<EOF > deploy.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: meu-site
spec:
  replicas: 2
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
      - name: nginx
        image: nginx:alpine
EOF

kubectl apply -f deploy.yaml
```

### Passo 3: Escalabilidade
O tráfego aumentou! Precisamos de mais réplicas.

```bash
kubectl scale deployment meu-site --replicas=5
kubectl get pods -w
```
*Veja os novos pods nascendo instantaneamente.*

### Passo 4: Rolling Update
Vamos atualizar a versão do Nginx. O Kubernetes fará isso gradualmente (sem downtime).

```bash
kubectl set image deployment/meu-site nginx=nginx:1.23
kubectl rollout status deployment/meu-site
```

### Passo 5: Self-Healing
Delete um dos pods manualmente e veja o que acontece.

```bash
POD_NAME=$(kubectl get pods -l app=web -o jsonpath="{.items[0].metadata.name}")
kubectl delete pod $POD_NAME
kubectl get pods -w
```
*O Deployment percebe que falta um pod e cria outro imediatamente.*

---

## 3. ✅ Checklist de Entrega

- [ ] Criar um Deployment via YAML.
- [ ] Escalar para 5 réplicas.
- [ ] Ver o Self-Healing em ação ao deletar um pod.
