# 🚀 The DevOps Bootcamp

Bem-vindo ao repositório oficial da mentoria **The DevOps Bootcamp**.
Este material foi desenhado para levar você do zero à engenharia de plataforma, com foco total em **cenários do mundo real** e **mão na massa**.

## 🗺️ A Jornada de Aprendizado

Siga a trilha sugerida abaixo para maximizar seu aprendizado. Cada módulo contém uma base teórica sólida e laboratórios práticos desafiadores.

### 🔹 Fase 1: A Base Sólida
Antes de automatizar, você precisa entender o que está sendo automatizado.

| Módulo | Descrição | Conteúdo |
| :--- | :--- | :--- |
| **1. Linux** 🐧 | O sistema operacional da nuvem. Shell, Permissões e Processos. | [📖 Teoria](./linux/linux.md) \| [🧪 Labs](./linux/labs/) |
| **2. Redes** 🌐 | TCP/IP, DNS, CIDR, VPNs e ferramentas de debug. | [📖 Teoria](./redes/redes.md) \| [🧪 Labs](./redes/labs/) |

### 🔹 Fase 2: Containers e Orquestração
A revolução do empacotamento e gerenciamento de aplicações.

| Módulo | Descrição | Conteúdo |
| :--- | :--- | :--- |
| **3. Docker** 🐳 | Criação de imagens otimizadas, Multistage builds e Segurança. | [📖 Teoria](./docker/docker.md) \| [🧪 Labs](./docker/labs/) |
| **4. K8s: Instalação** 🛠️ | Como subir clusters: Kind (Local) vs Kubeadm (Hard Way). | [📖 Teoria](./kubernetes-criando-cluster/kubernetes-criando-cluster.md) \| [🧪 Labs](./kubernetes-criando-cluster/labs/) |
| **5. K8s: Fundamentos** ⚓ | Pods, Deployments, Services, ConfigMaps e PVCs. | [📖 Teoria](./kubernetes/kubernetes.md) \| [🧪 Labs](./kubernetes/labs/) |
| **6. K8s: Cloud** ☁️ | AKS (Azure) vs EKS (AWS) e Autoscaling (HPA). | [📖 Teoria](./kubernetes-aks-e-eks/kubernetes-aks-e-eks.md) \| [🧪 Labs](./kubernetes-aks-e-eks/labs/) |

### 🔹 Fase 3: Infraestrutura como Código (IaC)
Nunca configure servidores manualmente. Codifique tudo.

| Módulo | Descrição | Conteúdo |
| :--- | :--- | :--- |
| **7. Terraform** 🏗️ | Provisionamento de infraestrutura (VPC, EC2, S3). | [📖 Teoria](./terraform/terraform.md) \| [🧪 Labs](./terraform/labs/) |
| **8. Ansible** 📜 | Gerenciamento de configuração e automação de S.O. | [📖 Teoria](./ansible/ansible.md) \| [🧪 Labs](./ansible/labs/) |
| **9. Crossplane** ☸️ | Transformando o Kubernetes em um Control Plane Universal. | [📖 Teoria](./crossplane/crossplane.md) \| [🧪 Labs](./crossplane/labs/) |

### 🔹 Fase 4: CI/CD & GitOps
A esteira de entrega de software moderna.

| Módulo | Descrição | Conteúdo |
| :--- | :--- | :--- |
| **10. GitHub Actions** 🤖 | Pipelines de Integração Contínua (CI). | [📖 Teoria](./github-actions/github-actions.md) \| [🧪 Labs](./github-actions/labs/) |
| **11. Helm & ArgoCD** 🐙 | Empacotamento e Entrega Contínua (CD) via GitOps. | [📖 Teoria](./helm-e-argocd/helm-e-argocd.md) \| [🧪 Labs](./helm-e-argocd/labs/) |

### 🔹 Fase 5: Day 2 Operations
Operando, monitorando e protegendo a produção.

| Módulo | Descrição | Conteúdo |
| :--- | :--- | :--- |
| **12. Observabilidade** 🔭 | Prometheus, Grafana, Métricas e Alertas Inteligentes. | [📖 Teoria](./observabilidade/observabilidade.md) \| [🧪 Labs](./observabilidade/labs/) |
| **13. Istio** ⛵ | Service Mesh: Tráfego avançado, Canary e mTLS. | [📖 Teoria](./istio/istio.md) \| [🧪 Labs](./istio/labs/) |

---

## 🛠️ Como usar este repositório

1.  **Clone o repo:**
    ```bash
    git clone https://github.com/rmnobarra/thedevopsbootcamp.git
    cd thedevopsbootcamp
    ```
2.  **Escolha um módulo:** Navegue pela tabela acima.
3.  **Leia a Teoria:** Entenda os conceitos no arquivo `.md` principal.
4.  **Execute os Labs:** Entre na pasta `/labs` do módulo. Lá você encontrará um `README.md` com o cenário "Mão na Massa".

## ⚠️ Pré-requisitos Gerais

Para aproveitar ao máximo, recomendamos ter instalado:
*   [Docker](https://docs.docker.com/get-docker/)
*   [Kubectl](https://kubernetes.io/docs/tasks/tools/)
*   [Kind](https://kind.sigs.k8s.io/) ou [Minikube](https://minikube.sigs.k8s.io/docs/)
*   [VS Code](https://code.visualstudio.com/) (com extensões de YAML, Kubernetes e Terraform)

---

**Bons estudos!** 🚀
