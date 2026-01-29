# Lab 02: Setup EKS (AWS) 🟧

> **Nível:** Intermediário  
> **Tempo Estimado:** 25 minutos (Setup)  
> **Custo:** $0.10/hora (Control Plane) + Custo das EC2 (Nodes).

---

## 1. 📖 Cenário

A AWS é a nuvem escolhida. Você precisa subir um cluster EKS seguindo as melhores práticas. Usaremos o `eksctl`, que configura VPC, IAM e Auto Scaling automaticamente.

---

## 2. ⚙️ Pré-requisitos

*   Conta AWS ativa.
*   AWS CLI configurado (`aws configure`).
*   `eksctl` instalado.
*   `kubectl` instalado.

---

## 3. 🚀 Passo a Passo

### Passo 1: O Comando Mágico
O `eksctl` abstrai centenas de linhas de CloudFormation. Vamos criar um cluster pequeno.
*Nota: Isso leva de 15 a 20 minutos. Vá pegar um café ☕.*

```bash
eksctl create cluster \
  --name lab-eks \
  --region us-east-1 \
  --nodegroup-name workers \
  --node-type t3.medium \
  --nodes 2 \
  --nodes-min 1 \
  --nodes-max 3 \
  --managed
```

### Passo 2: Conectando
O `eksctl` geralmente já configura o `~/.kube/config`. Se precisar atualizar manualmente:

```bash
aws eks update-kubeconfig --region us-east-1 --name lab-eks
```

Teste:
```bash
kubectl get nodes
```
*Você verá nós com nomes tipo `ip-192-168...ec2.internal`.*

### Passo 3: Deploy de Teste
```bash
kubectl create deployment nginx --image=nginx
kubectl expose deployment nginx --port=80 --type=LoadBalancer
kubectl get svc -w
```
*A AWS vai provisionar um ELB (Classic Load Balancer) para você. Copie o DNS gerado e acesse no navegador.*

---

## 4. 🧹 Cleanup (Essencial!)

O EKS é caro. Não esqueça ligado.

```bash
eksctl delete cluster --name lab-eks --region us-east-1
```
*Aguarde a confirmação de que a stack CloudFormation foi deletada.*

---

## 5. ✅ Checklist de Entrega

- [ ] Cluster criado com `eksctl`.
- [ ] `kubectl` conectado corretamente.
- [ ] Load Balancer da AWS criado e acessível.

```