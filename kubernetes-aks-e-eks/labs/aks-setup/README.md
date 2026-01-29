# Lab 01: Setup AKS (Azure) 🟦

> **Nível:** Intermediário  
> **Tempo Estimado:** 20 minutos (Setup)  
> **Custo:** Você pagará pelas VMs (Nodes) enquanto estiverem ligadas.

---

## 1. 📖 Cenário

Você precisa provisionar um cluster Kubernetes na Azure para hospedar a nova aplicação da empresa. Usaremos a linha de comando (`az cli`) para automação e repetibilidade.

---

## 2. ⚙️ Pré-requisitos

* Conta Azure ativa (Free Tier serve).
* Azure CLI instalado (`az version`).
* `kubectl` instalado.

---

## 3. 🚀 Passo a Passo

### Passo 1: Login e Preparação
```bash
az login
# Siga as instruções no navegador

# Defina variáveis para facilitar
RG="lab-aks-rg"
LOC="eastus"
CLUSTER="meu-aks"

# Criar o Resource Group (uma pasta lógica)
az group create --name $RG --location $LOC
```

### Passo 2: Criando o Cluster
Vamos criar um cluster com 2 nós simples.
*Nota: Isso pode levar de 5 a 10 minutos.*

```bash
az aks create \
  --resource-group $RG \
  --name $CLUSTER \
  --node-count 2 \
  --node-vm-size Standard_DS2_v2 \
  --generate-ssh-keys \
  --enable-managed-identity
```

### Passo 3: Conectando (Kubeconfig)
Baixe as credenciais para o seu `kubectl` local.

```bash
az aks get-credentials --resource-group $RG --name $CLUSTER
```

Teste a conexão:
```bash
kubectl get nodes
```
*Você deve ver 2 nós com status Ready.*

### Passo 4: Deploy de Teste
```bash
kubectl create deployment nginx --image=nginx
kubectl expose deployment nginx --port=80 --type=LoadBalancer
kubectl get svc -w
```
*Aguarde até aparecer um EXTERNAL-IP. Esse é o Load Balancer da Azure funcionando!*

---

## 4. 🧹 Cleanup (Muito Importante!)

Para parar de pagar, delete o Resource Group. Isso apaga o cluster, os discos e o Load Balancer de uma vez.

```bash
az group delete --name $RG --yes --no-wait
```

---

## 5. ✅ Checklist de Entrega

- [ ] Cluster criado e com status `Succeeded`.
- [ ] `kubectl get nodes` retornando os nós da Azure.
- [ ] Aplicação Nginx acessível via IP público.

```