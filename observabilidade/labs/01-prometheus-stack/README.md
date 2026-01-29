# Lab 01: Prometheus Stack com Helm 📊

> **Nível:** Iniciante  
> **Tempo Estimado:** 15 minutos  
> **Foco:** Instalação da stack completa de observabilidade.

---

## 1. 📖 Cenário

Você precisa monitorar seu cluster Kubernetes. Instalar Prometheus, Alertmanager, Grafana e Node Exporter manualmente daria muito trabalho.
Usaremos o **kube-prometheus-stack**, um Chart Helm que instala tudo configurado e pronto para produção.

---

## 2. ⚙️ Pré-requisitos

* Cluster Kubernetes.
* Helm instalado.

---

## 3. 🚀 Passo a Passo

### Passo 1: Adicionar Repositório Helm
```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
```

### Passo 2: Instalação
Vamos criar um namespace dedicado para monitoramento.

```bash
kubectl create namespace monitoring

helm install prometheus prometheus-community/kube-prometheus-stack \
  --namespace monitoring \
  --create-namespace \
  --set grafana.adminPassword=admin123
```

### Passo 3: Verificação
Aguarde todos os pods ficarem `Running`.

```bash
kubectl get pods -n monitoring -w
```

### Passo 4: Acessando o Grafana
Para ver os dashboards, precisamos expor a porta.

```bash
kubectl port-forward -n monitoring svc/prometheus-grafana 3000:80
```

1.  Acesse `http://localhost:3000`.
2.  Login: `admin` / `admin123`.
3.  Explore os dashboards pré-instalados (Ex: "Kubernetes / Compute Resources / Cluster").

---

## 4. ✅ Checklist de Entrega

- [ ] Stack instalada via Helm.
- [ ] Acesso ao Grafana com senha configurada.
- [ ] Visualização de métricas do cluster (CPU/Memória).

```