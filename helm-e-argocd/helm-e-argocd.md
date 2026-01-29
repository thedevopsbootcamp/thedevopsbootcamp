# Módulo: GitOps com Helm e ArgoCD 🐙

Bem-vindo ao módulo de GitOps! Aqui aprenderemos como gerenciar infraestrutura Kubernetes de forma declarativa, versionada e automatizada.

---

## 1. O que é GitOps?

GitOps é um modelo operacional para aplicações Cloud Native que usa o **Git** como a única fonte da verdade (Source of Truth) para a infraestrutura e aplicações.

### Os 4 Princípios do GitOps
1.  **Declarativo:** Todo o sistema é descrito em arquivos (YAML, Helm Charts).
2.  **Versionado:** O estado desejado é armazenado no Git.
3.  **Imutável:** Mudanças são aprovadas via Pull Requests, não via comandos manuais (`kubectl apply`).
4.  **Pull Automático:** Agentes de software garantem que o estado atual do cluster seja igual ao estado desejado no Git.

---

## 2. Helm: O Gerenciador de Pacotes do K8s

Gerenciar centenas de arquivos YAML crus (Deployment, Service, Ingress, ConfigMap) é difícil. O Helm resolve isso empacotando tudo em **Charts**.

### Anatomia de um Chart
```text
meu-chart/
├── Chart.yaml          # Metadados (Nome, Versão)
├── values.yaml         # Variáveis de configuração (Default)
├── templates/          # Arquivos YAML com placeholders {{ .Values.imagem }}
└── charts/             # Dependências
```

### Por que usar?
*   **Reuso:** O mesmo chart pode ser instalado em Dev, Staging e Prod, mudando apenas o `values.yaml`.
*   **Ciclo de Vida:** Comandos simples para `install`, `upgrade` e `rollback`.

---

## 3. ArgoCD: O Agente GitOps

O ArgoCD é uma ferramenta de **Continuous Delivery** que roda dentro do seu cluster Kubernetes.

### Como funciona?
1.  O ArgoCD monitora um repositório Git.
2.  Ele compara o que está no Git com o que está rodando no Cluster.
3.  Se houver diferença (Drift), ele sincroniza (Sync) o cluster para ficar igual ao Git.

### Recursos Poderosos
*   **Self-Healing:** Se alguém deletar um Deployment manualmente, o ArgoCD recria automaticamente.
*   **Visualização:** Interface gráfica rica para ver a saúde das aplicações.
*   **SSO:** Integração com GitHub/Google para login.

---

## 4. Argo Rollouts: Entregas Progressivas

O Deployment padrão do Kubernetes faz uma atualização "Rolling Update" simples. O Argo Rollouts traz estratégias avançadas.

*   **Blue-Green:** Sobe a versão nova (Green) ao lado da antiga (Blue). Testa. Se ok, vira a chave de todo o tráfego.
*   **Canary:** Envia apenas uma pequena porcentagem de tráfego (ex: 5%) para a nova versão. Se não houver erros, aumenta gradualmente.

---

## 5. Laboratórios Práticos

A teoria ganha vida na prática. Acesse os laboratórios abaixo:

1.  **[Lab 01: Dominando o Helm](./labs/helm/)**
    *   Criar seu próprio Chart.
    *   Entender o `values.yaml`.
    *   Simular upgrades e rollbacks.

2.  **[Lab 02: GitOps com ArgoCD](./labs/helm-argo/)**
    *   Instalar o ArgoCD.
    *   Configurar uma aplicação GitOps.
    *   Ver o Self-Healing em ação.
    *   (Bônus) Fazer um Canary Deployment com Argo Rollouts.

---

## Recapitulação

*   **GitOps** = Git como fonte da verdade + Automação.
*   **Helm** empacota e versiona suas aplicações.
*   **ArgoCD** garante que o Cluster reflita o Git.
*   **Argo Rollouts** permite deploys seguros e graduais.