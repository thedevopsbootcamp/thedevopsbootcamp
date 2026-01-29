# Módulo: Crossplane

Bem-vindo ao módulo de Crossplane! Aqui vamos explorar como transformar seu cluster Kubernetes em um **Control Plane Universal** para gerenciar infraestrutura em qualquer nuvem.

---

## 1. O que é Crossplane?

O Crossplane é um projeto open-source (CNCF) que estende o Kubernetes para permitir que você gerencie infraestrutura (bancos de dados, buckets, clusters, redes) usando a mesma API que usa para gerenciar Pods e Services.

### 💡 Analogia: O Adaptador Universal
Imagine que o Kubernetes é uma tomada elétrica padrão. Cada nuvem (AWS, Azure, GCP) tem um plugue diferente. O **Crossplane** é o adaptador universal que permite ligar qualquer "aparelho" (recurso de infra) nessa tomada padrão do Kubernetes.

### Características Principais
*   **API-First:** Tudo é um recurso Kubernetes (YAML).
*   **Reconciliation (Self-Healing):** Monitora ativamente o estado da infraestrutura. Se alguém deletar um bucket manualmente na AWS, o Crossplane recria.
*   **Composability:** Permite criar suas próprias abstrações (ex: criar um recurso chamado `MyDatabase` que combina RDS + Security Group + Subnet).

---

## 2. Arquitetura e Conceitos

O Crossplane funciona instalando **CRDs (Custom Resource Definitions)** no seu cluster.

### Componentes Chave

1.  **Providers:**
    *   São os "drivers" que falam com as APIs das nuvens.
    *   Ex: `provider-aws`, `provider-azure`, `provider-sql`.
2.  **Managed Resources (MRs):**
    *   Representação 1:1 de um recurso na nuvem.
    *   Ex: Um `Bucket` no Crossplane cria um `S3 Bucket` na AWS.
3.  **Composite Resources (XRs):**
    *   Recursos personalizados que agrupam vários MRs.
    *   Ex: Um `XPostgres` pode criar uma instância RDS e configurar o firewall ao mesmo tempo.

---

## 3. Crossplane vs Terraform

Essa é a dúvida mais comum. Ambos fazem IaC, mas de formas diferentes.

| Característica | Terraform 🛠️ | Crossplane ☸️ |
| :--- | :--- | :--- |
| **Modelo** | Cliente-Lado (CLI) | Server-Lado (Control Plane) |
| **Linguagem** | HCL | YAML (Kubernetes API) |
| **Estado** | Arquivo estático (`tfstate`) | `etcd` (Banco do K8s) |
| **Reconciliação** | Apenas quando roda `apply` | Contínua (Loop eterno) |
| **Drift Detection** | Manual (`terraform plan`) | Automática e Corretiva |
| **Integração** | CI/CD Pipelines | GitOps (ArgoCD/Flux) Nativo |

### Quando usar qual?
*   **Terraform:** Ótimo para ambientes estáticos, bootstrapping inicial ou quando não se quer manter um cluster K8s de gerenciamento.
*   **Crossplane:** Ideal para Plataformas Internas de Desenvolvimento (IDP), onde se quer oferecer "Self-Service" para devs e garantir compliance contínuo (GitOps).

---

## 4. O Loop de Reconciliação

Diferente de ferramentas "Fire and Forget" (Atire e Esqueça), o Crossplane está sempre vigiando.

1.  **Observe:** Olha para a AWS/Azure/GCP. "O bucket ainda existe?"
2.  **Diff:** Compara com o YAML no cluster. "A configuração mudou?"
3.  **Act:** Se algo estiver diferente, ele corrige.

Isso garante que sua infraestrutura **nunca** diverja do código (Drift Correction).

---

## 5. Observabilidade

Como o Crossplane roda no Kubernetes, podemos usar a stack padrão de monitoramento:
*   **Prometheus:** Coleta métricas de cada Provider (tempo de criação, erros, total de recursos).
*   **Grafana:** Visualiza a saúde do seu Control Plane.

Isso dá aos times de plataforma uma visão em tempo real que arquivos `tfstate` não conseguem oferecer.

---

## 6. Laboratório Prático

Vamos colocar a mão na massa! No laboratório, você vai:
1.  Instalar o Crossplane no Kind/Minikube.
2.  Configurar o Provider AWS.
3.  Criar um S3 Bucket e uma VPC via YAML.
4.  Subir uma stack de monitoramento (Prometheus/Grafana) para ver as métricas do Crossplane.

👉 **[Acesse o Laboratório: Crossplane na Prática](./labs/crossplane/)**

---

## Recapitulação

*   Crossplane traz a infraestrutura para dentro do Kubernetes.
*   Ele oferece **correção automática de drift** (diferente do Terraform).
*   Utiliza **Providers** para conversar com as nuvens.
*   É a base moderna para construir **Plataformas Internas (IDPs)**.