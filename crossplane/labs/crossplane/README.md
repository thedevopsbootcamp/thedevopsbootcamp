# Lab: Crossplane Fundamentals & Observability ☸️

> **Nível:** Intermediário  
> **Tempo Estimado:** 60 minutos  
> **Foco:** Control Plane, AWS Providers, Metrics & Dashboards.

---

## 1. 📖 Cenário Real

Sua empresa decidiu adotar uma estratégia de **Plataforma Interna (IDP)**. O objetivo é permitir que desenvolvedores solicitem bancos de dados e filas diretamente via Kubernetes, sem abrir tickets. Além disso, o time de SRE precisa monitorar em tempo real quantos recursos estão sendo criados e se há erros na API da Cloud.

Sua missão:
1.  Transformar um cluster Kubernetes em um Control Plane com Crossplane.
2.  Provisionar infraestrutura real na AWS (S3 e VPC) usando arquivos YAML.
3.  Implementar observabilidade para visualizar o estado da infraestrutura no Grafana.

---

## 2. ⚙️ Pré-requisitos

*   Cluster Kubernetes rodando (Kind, Minikube ou EKS/AKS).
*   `kubectl` e `helm` instalados.
*   Credenciais da AWS (Access Key e Secret Key).

---

## 3. 🚀 Fase 1: Setup do Control Plane

### 1. Instalar o Crossplane
Vamos instalar o core do Crossplane usando Helm.

```bash
helm repo add crossplane-stable https://charts.crossplane.io/stable
helm repo update

helm install crossplane crossplane-stable/crossplane \
  --namespace crossplane-system \
  --create-namespace

# Verifique se os pods estão rodando
kubectl get pods -n crossplane-system
```

### 2. Instalar Providers (Drivers)
O Crossplane precisa de "drivers" para falar com a AWS. Vamos instalar a família de providers da AWS (S3 e EC2).

```bash
kubectl apply -f provider-aws.yaml
kubectl apply -f provider-ec2.yaml

# Aguarde até que estejam HEALTHY (pode demorar alguns minutos)
kubectl get providers
```

### 3. Configurar Credenciais
O Crossplane precisa de permissão para criar coisas na sua conta AWS.

1.  Edite o arquivo `aws-secret.yaml` e insira suas credenciais reais (base64 não é necessário aqui, pois o Crossplane fará o encode, mas o arquivo usa stringData).
    *   *Dica: Se preferir, crie o secret manualmente via linha de comando para não salvar credenciais em disco.*

2.  Aplique o segredo e a configuração do provider:
    ```bash
    kubectl apply -f aws-secret.yaml
    kubectl apply -f provider-config.yaml
    ```

---

## 4. ☁️ Fase 2: Provisionando Infraestrutura

Agora somos capazes de criar recursos AWS usando apenas `kubectl`.

### 1. Criando um S3 Bucket
```bash
# Edite o arquivo para garantir um nome de bucket único!
nano s3-bucket.yaml

kubectl apply -f s3-bucket.yaml
```

Verifique o status:
```bash
kubectl get buckets
# Quando estiver pronto, o status será SYNCED=True e READY=True
```

### 2. Criando uma VPC e Subnet
```bash
kubectl apply -f vpc.yaml

kubectl get vpcs
kubectl get subnets
```
*Note como gerenciamos redes complexas com arquivos YAML simples.*

---

## 5. 📊 Fase 3: Observabilidade

Vamos subir uma stack Prometheus + Grafana para monitorar nosso Control Plane.

### 1. Instalar Kube-Prometheus Stack
```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

helm install monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring \
  --create-namespace \
  --set grafana.adminPassword=admin123
```

### 2. Configurar Métricas do Crossplane
O Crossplane expõe métricas, mas o Prometheus precisa saber como raspá-las. O `ServiceMonitor` faz essa ponte.

```bash
kubectl apply -f service-monitor.yaml
```

### 3. Acessar o Grafana e Importar Dashboard
1.  Faça o port-forward para acessar o Grafana localmente:
    ```bash
    kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80
    ```
2.  Acesse `http://localhost:3000` (User: `admin`, Pass: `admin123`).
3.  Vá em **Dashboards > Import**.
4.  Copie o conteúdo do arquivo `crossplane-grafana-dashboard.json` e cole no JSON Import.
5.  Clique em **Load** e depois **Import**.

Agora você tem uma visão completa de quantos recursos existem, quantos estão saudáveis e o tempo de reconciliação!

---

## 6. 🧹 Cleanup (Importante!)

Para evitar cobranças na AWS, remova os recursos na ordem correta:

```bash
kubectl delete -f s3-bucket.yaml
kubectl delete -f vpc.yaml

# Verifique na AWS se tudo sumiu antes de prosseguir
```

Se quiser remover o Crossplane:
```bash
helm uninstall crossplane -n crossplane-system
helm uninstall monitoring -n monitoring
```
