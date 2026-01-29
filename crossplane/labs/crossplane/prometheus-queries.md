# Crossplane Prometheus Queries

## Port-forward to access Prometheus
```bash
kubectl port-forward svc/prometheus-operated 9090:9090 -n monitoring
```

Then access: http://localhost:9090

## Working Queries

### 1. Total de recursos gerenciados (Total Managed Resources)
```promql
sum(crossplane_managed_resource_exists)
```
Shows total count of all managed resources across all providers

### 2. Recursos no estado Ready (Resources Ready)
```promql
sum(crossplane_managed_resource_ready)
```
Shows total count of resources that are in Ready state

### 3. Recursos Ready por tipo (Ready Resources by Type/Kind)
```promql
sum(crossplane_managed_resource_ready) by (gvk)
```
Shows ready resources grouped by resource type (GVK = Group/Version/Kind)

### 4. Taxa de reconciliação por controller (Reconciliation Rate by Controller)
```promql
sum(rate(controller_runtime_reconcile_total{job=~"provider-.*"}[5m])) by (controller)
```
Shows the rate of reconciliations per controller over the last 5 minutes

### 5. Duração de reconciliação (Reconciliation Duration)
```promql
histogram_quantile(0.99, 
  sum(rate(controller_runtime_reconcile_time_seconds_bucket{job=~"provider-.*"}[5m])) by (controller, le)
)
```
Shows 99th percentile of reconciliation time by controller

### 6. Providers com problema (Unhealthy Providers)
```promql
count(kube_pod_status_phase{namespace="crossplane-system",pod=~"provider-.*",phase!="Running"}) by (pod)
```
Note: This uses kube-state-metrics to check if provider pods are not running

### Alternative: Provider pod status
```promql
up{job=~"provider-.*"} == 0
```
Shows which provider metrics endpoints are down

## Additional Useful Queries

### Resources que existem mas não estão Ready
```promql
sum(crossplane_managed_resource_exists) - sum(crossplane_managed_resource_ready)
```

### Total de recursos por provider
```promql
sum(crossplane_managed_resource_exists) by (job)
```

### Taxa de erros de reconciliação
```promql
sum(rate(controller_runtime_reconcile_errors_total{job=~"provider-.*"}[5m])) by (controller)
```

### Tempo médio de deleção de recursos
```promql
crossplane_managed_resource_deletion_seconds_sum / crossplane_managed_resource_deletion_seconds_count
```
