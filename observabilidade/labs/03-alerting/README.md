# Lab 03: Criando Alertas Inteligentes 🚨

> **Nível:** Avançado  
> **Tempo Estimado:** 20 minutos  
> **Foco:** PrometheusRule e Alertmanager.

---

## 1. 📖 Cenário

O time de operações não pode ficar olhando dashboards 24/7.
Você precisa configurar um alerta automático: "Se a taxa de erro da API passar de 5% OU o estoque acabar, me avise!".

---

## 2. 🚀 Passo a Passo

### Passo 1: Definindo as Regras
O Prometheus Operator usa um CRD chamado `PrometheusRule`.

Crie o arquivo `prometheus-rules.yaml`:
```yaml
apiVersion: monitoring.coreos.com/v1
kind: PrometheusRule
metadata:
  name: ecommerce-alerts
  namespace: monitoring
  labels:
    release: prometheus
spec:
  groups:
  - name: ecommerce
    rules:
    # Alerta de Estoque Baixo
    - alert: LowProductStock
      expr: product_stock < 20
      for: 1m
      labels:
        severity: critical
      annotations:
        summary: "Estoque Crítico!"
        description: "O produto {{ $labels.product }} tem apenas {{ $value }} unidades."

    # Alerta de Taxa de Erro
    - alert: HighErrorRate
      expr: rate(http_requests_total{status="500"}[5m]) > 0
      for: 1m
      labels:
        severity: warning
      annotations:
        summary: "API com erros 500"
```

### Passo 2: Aplicando
```bash
kubectl apply -f prometheus-rules.yaml
```

### Passo 3: Verificando no Prometheus
1.  Acesse o Prometheus -> Aba **Alerts**.
2.  Você deve ver `LowProductStock` (provavelmente verde/inativo se o estoque estiver alto).

### Passo 4: Disparando o Alerta
Vamos simular uma crise.
Rode um script que faz compras massivas de laptops até zerar o estoque.

```bash
# (Pseudo-código, rode manualmente curl várias vezes)
curl -X POST ... {"product": "laptop"}
```
*Ou apenas edite o código Python para iniciar com estoque baixo.*

Quando o estoque cair, o alerta mudará para **Pending** e depois **Firing**.

### Passo 5: Alertmanager
Acesse o Alertmanager (Porta 9093).
Você verá o alerta disparado lá. Em um cenário real, o Alertmanager enviaria um Slack ou Email.

---

## 3. ✅ Checklist de Entrega

- [ ] `PrometheusRule` criado e aplicado.
- [ ] Alerta visível na interface do Prometheus.
- [ ] Alerta em estado `Firing` após simulação.
