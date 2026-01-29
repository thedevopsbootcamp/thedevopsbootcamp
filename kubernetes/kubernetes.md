# Módulo: Kubernetes (K8s) ⚓

Bem-vindo ao módulo de Kubernetes! O sistema operacional da nuvem.

---

## 1. Arquitetura do Cluster

Um cluster Kubernetes é formado por dois tipos de máquinas:

### Control Plane (O Cérebro) 🧠
Toma as decisões globais (ex: agendar pods, detectar falhas).
*   **API Server:** A porta de entrada (REST API). Tudo fala com ele.
*   **Etcd:** O banco de dados do cluster (chave-valor).
*   **Scheduler:** Decide em qual nó o pod vai rodar.
*   **Controller Manager:** Garante que o estado atual = estado desejado.

### Worker Nodes (Os Músculos) 💪
Onde suas aplicações realmente rodam.
*   **Kubelet:** O agente que fala com o API Server.
*   **Kube-proxy:** Cuida da rede (regras de IPtables).
*   **Container Runtime:** O software que roda os containers (ex: containerd, docker).

---

## 2. Workloads (Cargas de Trabalho)

No K8s, você não roda "containers" diretamente. Você roda objetos que gerenciam containers.

| Objeto | Para que serve? | Exemplo |
| :--- | :--- | :--- |
| **Pod** | A menor unidade. Um ou mais containers juntos. Efêmero. | Um container Nginx. |
| **Deployment** | Gerencia réplicas de Pods (Stateless). Garante Updates e Rollbacks. | Web Servers, APIs. |
| **StatefulSet** | Para aplicações que precisam de identidade fixa e ordem. | Bancos de Dados (Postgres, Redis). |
| **DaemonSet** | Garante um Pod por Nó do cluster. | Logs (Fluentd), Monitoramento. |
| **Job / CronJob** | Tarefas que têm início e fim (não ficam rodando para sempre). | Scripts de Backup, Relatórios. |

---

## 3. Redes e Serviços 🌐

Como acessar os Pods? Eles morrem e mudam de IP. O **Service** resolve isso criando um IP fixo.

### Tipos de Service
1.  **ClusterIP:** Acessível apenas *dentro* do cluster (Padrão).
2.  **NodePort:** Abre uma porta em *todos* os nós (ex: 30000-32767).
3.  **LoadBalancer:** Pede um LB real para o provedor de nuvem (AWS/Azure).

### Ingress 🚪
Um roteador HTTP/HTTPS inteligente. Permite hospedar vários sites no mesmo IP (baseado em host ou path).
*   `api.meusite.com` -> Service API
*   `meusite.com/blog` -> Service Blog

---

## 4. Armazenamento e Configuração 💾

### Configuração
*   **ConfigMap:** Arquivos de configuração em texto plano (ex: `nginx.conf`).
*   **Secret:** Dados sensíveis (Senhas, Chaves API) codificados em Base64.

### Persistência (Storage)
*   **PV (Persistent Volume):** O disco físico (HD/SSD) disponível.
*   **PVC (Persistent Volume Claim):** O "ticket" que o Pod usa para pedir um pedaço do disco.
*   **StorageClass:** Cria discos automaticamente na nuvem (Provisionamento Dinâmico).

---

## 5. Laboratórios Práticos

Vamos colocar a mão na massa!

1.  **[Lab 01: Pods e Deployments](./labs/01-pods-deployments/)**
    *   Criar seu primeiro Pod.
    *   Escalar com Deployments.
    *   Fazer um Rolling Update.
2.  **[Lab 02: Redes (Services & Ingress)](./labs/02-networking/)**
    *   Expor aplicações internamente e externamente.
    *   Entender a diferença entre NodePort e ClusterIP.
3.  **[Lab 03: Armazenamento (PV & PVC)](./labs/03-storage/)**
    *   Salvar dados que sobrevivem ao restart do Pod.
    *   Usar ConfigMaps para injetar configurações.

---

## Recapitulação

*   O **Control Plane** gerencia; os **Nodes** executam.
*   Use **Deployments** para apps Stateless e **StatefulSets** para bancos.
*   **Services** dão endereço fixo para Pods dinâmicos.
*   **PVCs** garantem que seus dados não sumam.