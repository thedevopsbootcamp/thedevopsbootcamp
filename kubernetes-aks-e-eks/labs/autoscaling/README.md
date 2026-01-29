# Lab 03: Horizontal Pod Autoscaler (HPA) 📈

> **Nível:** Intermediário  
> **Tempo Estimado:** 20 minutos  
> **Foco:** Metrics Server e Escalonamento Automático.

---

## 1. 📖 Cenário

Sua aplicação bombou! O tráfego triplicou e o site ficou lento.
Você precisa configurar o Kubernetes para adicionar mais réplicas automaticamente quando a CPU passar de 50%.

---

## 2. ⚙️ Pré-requisitos

*   Um cluster rodando (AKS, EKS, Kind ou Minikube).

---

## 3. 🚀 Passo a Passo

### Passo 1: O Metrics Server
O HPA precisa de métricas.
*   **AKS:** Já costuma vir habilitado ou habilite com `az aks update --enable-azure-rbac`.
*   **EKS / Outros:** Instale o padrão da comunidade:
    ```bash
    kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml
    ```
    *Se estiver usando Kind/Minikube e der erro de certificado, use o patch insecure (procure na doc do Kind).*

Verifique se está funcionando:
```bash
kubectl top nodes
```

### Passo 2: A Aplicação "Pesada"
Vamos subir uma aplicação PHP feita para gastar CPU.

```bash
cat <<EOF | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: php-apache
spec:
  selector:
    matchLabels:
      run: php-apache
  replicas: 1
  template:
    metadata:
      labels:
        run: php-apache
    spec:
      containers:
      - name: php-apache
        image: registry.k8s.io/hpa-example
        ports:
        - containerPort: 80
        resources:
          limits:
            cpu: 500m
          requests:
            cpu: 200m
---
apiVersion: v1
kind: Service
metadata:
  name: php-apache
  labels:
    run: php-apache
spec:
  ports:
  - port: 80
  selector:
    run: php-apache
EOF
```

### Passo 3: Configurando o HPA
Regra: "Mantenha a CPU em 50%. Se passar, crie mais pods (até 10)."

```bash
kubectl autoscale deployment php-apache --cpu-percent=50 --min=1 --max=10
```

Veja o status:
```bash
kubectl get hpa
```

### Passo 4: Gerando Carga (Stress Test)
Vamos criar um pod separado só para ficar mandando requisições infinitas.

```bash
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while true; do wget -q -O- http://php-apache; done"
```

### Passo 5: Assistindo o Show
Em **outro terminal**, observe o HPA reagindo:

```bash
kubectl get hpa -w
```
*Você verá o TARGET subir (ex: 250%/50%) e o REPLICAS aumentar de 1 -> 4 -> 8...*

Pare o load generator (Ctrl+C) e veja o número de réplicas cair (Scale Down) após alguns minutos.

---

## 4. ✅ Checklist de Entrega

- [ ] `kubectl top pods` retornando valores.
- [ ] HPA configurado.
- [ ] Ver o número de pods aumentar sob carga e diminuir sem carga.
