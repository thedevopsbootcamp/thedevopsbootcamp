# Lab 02: Instrumentando Aplicações (Python) 🐍

> **Nível:** Intermediário  
> **Tempo Estimado:** 30 minutos  
> **Foco:** Métricas Customizadas (Counter, Gauge, Histogram).

---

## 1. 📖 Cenário

Monitorar CPU é fácil. Mas como saber "Quantas vendas ocorreram?" ou "Qual o valor do estoque?".
Para isso, precisamos **instrumentar** a aplicação, ou seja, alterar o código para expor essas métricas.

---

## 2. ⚙️ Pré-requisitos

*   Lab 01 concluído (Prometheus rodando).
*   Docker (para build) e Kind/Minikube (para load).

---

## 3. 🚀 Passo a Passo

### Passo 1: Analisando o Código
Veja o arquivo `ecommerce-api.py`. Ele usa a biblioteca `prometheus_client` para expor métricas na rota `/metrics`.

### Passo 2: Build e Load
Vamos construir a imagem e colocá-la dentro do cluster.

```bash
cd observabilidade/labs/02-instrumentation

# Build
docker build -t ecommerce-api:latest .

# Se usando Kind:
kind load docker-image ecommerce-api:latest --name seu-cluster

# Se usando Minikube:
minikube image load ecommerce-api:latest
```

### Passo 3: Deploy
Vamos aplicar o Deployment, Service e, o mais importante, o **ServiceMonitor**.
O `ServiceMonitor` diz ao Prometheus: "Olhe para este serviço e raspe as métricas a cada 15s".

```bash
kubectl apply -f ecommerce-deployment.yaml
```

### Passo 4: Gerando Tráfego
A aplicação precisa ser usada para gerar dados.

1.  Faça Port-Forward da API:
    ```bash
    kubectl port-forward svc/ecommerce-api 8080:8080
    ```

2.  Em outro terminal, rode o script de tráfego:
    ```bash
    chmod +x generate-traffic.sh
    ./generate-traffic.sh
    ```

### Passo 5: Vendo as Métricas no Prometheus
1.  Acesse o Prometheus (Port-forward 9090).
2.  Busque por `sales_total`.
3.  Você verá o contador subindo em tempo real!

---

## 4. ✅ Checklist de Entrega

- [ ] Aplicação rodando.
- [ ] ServiceMonitor configurado.
- [ ] Métricas customizadas aparecendo no Prometheus.
