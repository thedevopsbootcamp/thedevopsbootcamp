# Lab 01: Cluster Local com Kind 📦

> **Nível:** Iniciante  
> **Tempo Estimado:** 10 minutos  
> **Foco:** Setup rápido para Desenvolvimento.

---

## 1. 📖 Cenário

Você quer testar uma aplicação Kubernetes no seu laptop. Subir VMs (VirtualBox) é pesado e lento.
O **Kind** sobe o cluster usando containers Docker como "nós". É leve, rápido e descartável.

---

## 2. ⚙️ Pré-requisitos

*   Docker instalado e rodando.
*   Ferramenta `kind` instalada (https://kind.sigs.k8s.io/).
*   `kubectl` instalado.

---

## 3. 🚀 Passo a Passo

### Passo 1: Cluster Simples
O jeito mais rápido de começar:

```bash
kind create cluster --name meu-cluster
```

Verifique:
```bash
kubectl get nodes
```
*Você verá apenas 1 nó que faz papel de Control Plane e Worker.*

### Passo 2: Cluster Multi-Node (Simulando Produção)
Vamos deletar o anterior e criar algo mais robusto: 1 Control Plane e 2 Workers.

1.  Delete o antigo:
    ```bash
    kind delete cluster --name meu-cluster
    ```

2.  Crie um arquivo de configuração `kind-config.yaml`:
    ```yaml
    kind: Cluster
    apiVersion: kind.x-k8s.io/v1alpha4
    nodes:
    - role: control-plane
    - role: worker
    - role: worker
    ```

3.  Crie o cluster usando a config:
    ```bash
    kind create cluster --name cluster-multi --config kind-config.yaml
    ```

### Passo 3: Verificação
```bash
kubectl get nodes
```
*Agora você deve ver 3 nós!*

---

## 4. ✅ Checklist de Entrega

- [ ] Cluster criado com sucesso.
- [ ] `kubectl get nodes` mostrando 3 nós (1 master, 2 workers).

---

## 5. 🧹 Cleanup

```bash
kind delete cluster --name cluster-multi
```
