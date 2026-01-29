# Módulo: Criando Clusters Kubernetes 🛠️

Bem-vindo ao "Capô do Motor". Aqui vamos aprender como o cluster nasce, desde opções locais até instalações complexas em servidores físicos.

---

## 1. O Espectro de Instalação

Existem dezenas de formas de instalar K8s. A escolha depende do seu objetivo.

| Ferramenta | Uso Ideal | Prós | Contras |
| :--- | :--- | :--- | :--- |
| **Kind** | Dev Local / CI | Roda dentro do Docker. Rápido. | Não serve para produção. |
| **Minikube** | Dev Local / Aprendizado | Fácil, suporta Drivers (VM, Docker). | Um pouco mais pesado que o Kind. |
| **K3s** | Edge / IoT / Dev | Binário único (<100MB). Extremamente leve. | Algumas features simplificadas. |
| **Kubeadm** | Produção (Bare Metal) | Padrão oficial. Controle total. | Setup manual complexo (HA, Etcd). |
| **Kubespray** | Produção (Ansible) | Automatiza o Kubeadm em escala. | Curva de aprendizado do Ansible. |
| **EKS/AKS** | Produção (Cloud) | Gerenciado pela nuvem. | Custo. |

---

## 2. Kubeadm: O Padrão Ouro

O `kubeadm` é a ferramenta oficial para bootstrap de clusters. Ele faz o trabalho pesado de configurar os certificados, subir os pods estáticos (API Server, Etcd) e gerar os tokens de join.

### O Fluxo de Instalação (Resumo)
1.  **Pré-requisitos:** Desligar Swap, instalar Container Runtime (containerd).
2.  **Init:** Rodar `kubeadm init` no primeiro nó (Control Plane).
3.  **Network:** Instalar um CNI (Container Network Interface) como Calico ou Flannel.
4.  **Join:** Rodar `kubeadm join` nos outros nós (Workers).

---

## 3. Alta Disponibilidade (HA)

Em produção, você não pode ter apenas um Control Plane. Se ele cair, você perde o controle do cluster.
A arquitetura HA envolve:
*   **Múltiplos Masters:** Geralmente 3.
*   **Load Balancer:** Um VIP (Virtual IP) na frente dos API Servers.
*   **Etcd Cluster:** O banco de dados distribuído e replicado.

---

## 4. Laboratórios Práticos

Escolha seu nível de dificuldade:

1.  **[Lab 01: Cluster Local com Kind (Fácil)](./labs/kind-setup/)**
    *   Suba um cluster multi-node no seu Docker em 2 minutos.
    *   Ideal para dia a dia de desenvolvimento.

2.  **[Lab 02: Cluster HA com Kubeadm e Vagrant (Difícil)](./labs/kubeadm-vagrant/)**
    *   O desafio final.
    *   Provisione VMs com Vagrant.
    *   Configure Load Balancer (HAProxy).
    *   Faça o bootstrap manual de um cluster de Alta Disponibilidade.

---

## Recapitulação

*   Para estudar: Use **Kind**.
*   Para servidores físicos: Use **Kubeadm**.
*   Para nuvem: Use **EKS/AKS**.
