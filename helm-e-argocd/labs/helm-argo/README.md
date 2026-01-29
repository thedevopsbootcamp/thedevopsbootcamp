# Lab 02: GitOps com ArgoCD & Rollouts 🐙

> **Nível:** Intermediário  
> **Tempo Estimado:** 45 minutos  
> **Foco:** Instalação ArgoCD, Sync, Self-Healing e Canary Deployments.

---

## 1. 📖 Cenário Real

No Lab 01, você rodou `helm install` manualmente. Se seu computador quebrar, quem sabe o que está rodando em produção?
A **Useless Corp** exige auditoria total. Nada entra no cluster sem passar pelo Git.
Sua missão é instalar o **ArgoCD** e configurar o deploy automático da aplicação "Retro Synth".

---

## 2. ⚙️ Pré-requisitos

*   Cluster Kubernetes.
*   **Repositório Git:** Você precisa subir a pasta `retro-synth-chart` (do Lab 01) para um repositório seu no GitHub. O ArgoCD vai ler de lá.

---

## 3. 🚀 Parte 1: ArgoCD Básico

### Passo 1: Instalação do ArgoCD
```bash
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

# Aguarde tudo ficar "Running"
kubectl get pods -n argocd -w
```

### Passo 2: Acessando a Interface
1.  **Senha Admin:** O Argo gera uma senha aleatória inicial.
    ```bash
    kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d && echo
    ```
2.  **Port-Forward:**
    ```bash
    kubectl port-forward svc/argocd-server -n argocd 8080:443
    ```
3.  Abra `https://localhost:8080` (Ignore o aviso de segurança SSL).
    *   User: `admin`
    *   Pass: (A senha que você pegou acima).

### Passo 3: Criando a Aplicação (GitOps)
Na interface do ArgoCD:
1.  **New App**.
2.  **Application Name:** `retro-synth`.
3.  **Project:** `default`.
4.  **Sync Policy:** `Automatic` (Marque `Prune Resources` e `Self Heal`).
5.  **Repository URL:** (URL do SEU repositório Git onde está o chart).
6.  **Path:** `retro-synth-chart` (ou o caminho onde você colocou).
7.  **Cluster URL:** `https://kubernetes.default.svc`.
8.  **Namespace:** `retro-synth-gitops`.
9.  Clique em **Create**.

### Passo 4: O Poder do GitOps
O ArgoCD vai baixar o chart e aplicar no cluster.
1.  Veja a aplicação ficar "Healthy" e "Synced".
2.  Tente deletar o Deployment manualmente:
    ```bash
    kubectl delete deployment retro-synth -n retro-synth-gitops
    ```
3.  Observe o ArgoCD recriando-o quase instantaneamente. Isso é **Self-Healing**!

---

## 4. 🚀 Parte 2: Argo Rollouts (Advanced)

Vamos substituir o Deployment padrão por um **Canary Deployment**.

### Passo 1: Instalar Argo Rollouts
```bash
kubectl create namespace argo-rollouts
kubectl apply -n argo-rollouts -f https://github.com/argoproj/argo-rollouts/releases/latest/download/install.yaml
```

### Passo 2: O Manifesto Rollout
Você precisará alterar o template do seu chart (no Git).
Em vez de `kind: Deployment`, usaremos `kind: Rollout`.

*Exemplo de spec:*
```yaml
apiVersion: argoproj.io/v1alpha1
kind: Rollout
metadata:
  name: retro-synth
spec:
  replicas: 5
  strategy:
    canary:
      steps:
      - setWeight: 20
      - pause: {}
      - setWeight: 50
      - pause: {duration: 10}
  # ... (resto igual ao Deployment)
```

### Passo 3: Observando o Rollout
Após commitar a mudança e o ArgoCD sincronizar, instale o plugin do kubectl para visualizar:

```bash
kubectl argo rollouts get rollout retro-synth -n retro-synth-gitops --watch
```

---

## 5. ✅ Checklist de Entrega

- [ ] Acessar a UI do ArgoCD.
- [ ] Aplicação sincronizada automaticamente via Git.
- [ ] Self-healing demonstrado (deletar e ver voltar).
- [ ] (Bônus) Rollout Canary executado.

---

## 6. 🧹 Cleanup

```bash
kubectl delete namespace argocd argo-rollouts retro-synth-gitops
```
