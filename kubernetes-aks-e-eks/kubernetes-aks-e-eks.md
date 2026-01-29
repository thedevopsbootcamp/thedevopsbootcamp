# Módulo: Kubernetes Gerenciado (AKS vs EKS) ☁️

Bem-vindo ao mundo do Kubernetes Gerenciado! Aqui deixamos de instalar o K8s "na unha" e passamos a usar serviços de classe mundial da Azure e AWS.

---

## 1. Por que Kubernetes Gerenciado?

Gerenciar o Control Plane (Etcd, API Server, Scheduler) é difícil e arriscado. Se o Etcd quebrar, seu cluster morre.
Nos serviços gerenciados (Managed Services):
*   **A Nuvem cuida do Control Plane:** Backup, Patching, Alta Disponibilidade.
*   **Você cuida dos Workers:** Onde seus pods rodam.
*   **SLA Garantido:** 99.95% ou mais de disponibilidade.

---

## 2. O Grande Duelo: AKS vs EKS

| Característica | Azure Kubernetes Service (AKS) 🟦 | Amazon EKS (AWS) 🟧 |
| :--- | :--- | :--- |
| **Control Plane** | **Gratuito** (Por padrão) | **$0.10/hora** (~$73/mês) |
| **Upgrades** | Automáticos (se configurado) | Manuais (Controlados pelo usuário) |
| **Integração** | Entra ID (Azure AD), GitHub Actions | AWS IAM, CloudWatch, ECR |
| **Networking** | Azure CNI (IPs reais da VNet) ou Kubenet | Amazon VPC CNI (IPs reais da VPC) |
| **Serverless** | Virtual Nodes (ACI) | Fargate |

### AKS (Azure)
*   **Prós:** Mais barato para clusters pequenos (Control plane grátis). Experiência de desenvolvedor (DX) excelente com VS Code e GitHub.
*   **Contras:** Historicamente teve mais instabilidade, mas melhorou muito.

### EKS (AWS)
*   **Prós:** A escolha "padrão" do mercado. Extremamente maduro e estável. Integração profunda com o ecossistema AWS.
*   **Contras:** Custo fixo do control plane. Setup inicial um pouco mais complexo.

---

## 3. Matriz de Decisão

Quando escolher qual?

**Escolha AKS se:**
*   Você já usa Microsoft (Office 365, Active Directory).
*   Quer economizar em ambientes de desenvolvimento (Dev/Test).
*   Precisa rodar Containers Windows com facilidade.

**Escolha EKS se:**
*   Sua empresa já está na AWS.
*   Você precisa de escala massiva e estabilidade comprovada.
*   Você quer usar Fargate para não gerenciar servidores de forma alguma.

---

## 4. Melhores Práticas de SRE

Independente da nuvem:
1.  **IaC:** Nunca crie clusters no console. Use Terraform, Crossplane ou CLI (`az`, `eksctl`).
2.  **Autoscaling:** Configure o *Cluster Autoscaler* para adicionar nós quando faltar CPU/RAM.
3.  **Spot Instances:** Use instâncias Spot (leilão) para ambientes de Dev/Staging (até 90% mais barato).
4.  **Least Privilege:** No AWS use IRSA (IAM Roles for Service Accounts). No Azure use Workload Identity.

---

## 5. Laboratórios Práticos

Prepare seu cartão de crédito (ou créditos gratuitos) e vamos subir clusters reais!

1.  **[Lab 01: Setup AKS (Azure)](./labs/aks-setup/)**
    *   Criar Resource Group e Cluster via CLI.
2.  **[Lab 02: Setup EKS (AWS)](./labs/eks-setup/)**
    *   Usar `eksctl` para subir um cluster production-ready.
3.  **[Lab 03: Autoscaling na Prática](./labs/autoscaling/)**
    *   Instalar Metrics Server.
    *   Configurar HPA (Horizontal Pod Autoscaler).
    *   Gerar carga e ver os pods multiplicarem.

---

## Recapitulação

*   **AKS** é amigável e tem control plane grátis.
*   **EKS** é robusto e padrão de mercado, mas cobra pelo control plane.
*   Use serviços gerenciados para focar na aplicação, não na infraestrutura do K8s.
