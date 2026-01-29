# Lab 01: Dominando o Helm ☸️

> **Nível:** Iniciante  
> **Tempo Estimado:** 30 minutos  
> **Foco:** Estrutura de Charts, Values, Upgrade e Rollback.

---

## 1. 📖 Cenário Real

Você precisa fazer o deploy da aplicação "Retro Synth". No passado, você usaria vários arquivos `kubectl apply -f deployment.yaml`, `kubectl apply -f service.yaml`, etc.
Agora, você vai empacotar tudo isso em um **Helm Chart**, permitindo versionamento e fácil configuração.

---

## 2. ⚙️ Pré-requisitos

*   Cluster Kubernetes rodando (Kind, Minikube).
*   Helm instalado (`helm version`).

---

## 3. 🚀 Passo a Passo

### Passo 1: Explorando o Chart
Nesta pasta já existe um chart chamado `retro-synth-chart`. Vamos entender sua estrutura.

```bash
cd helm-e-argocd/labs/helm
tree retro-synth-chart
```
*   **Chart.yaml**: A identidade do chart (nome, versão).
*   **values.yaml**: As configurações padrão. Abra este arquivo e veja como definimos a imagem e o número de réplicas.
*   **templates/**: Onde a mágica acontece. O Helm combina esses arquivos com o `values.yaml` para gerar o YAML final.

### Passo 2: Validando (Dry-Run)
Antes de instalar, é boa prática ver o que será gerado.

```bash
helm install retro-synth ./retro-synth-chart \
  --namespace dev \
  --create-namespace \
  --dry-run --debug
```
*Analise a saída. Você verá os manifestos Kubernetes puros.*

### Passo 3: Instalação
Vamos instalar de verdade.

```bash
helm install retro-synth ./retro-synth-chart \
  --namespace dev \
  --create-namespace
```

Verifique se subiu:
```bash
helm list -n dev
kubectl get pods -n dev
```

### Passo 4: O Poder do Upgrade
O time de dev pediu para aumentar para 3 réplicas. Você **não** precisa editar o arquivo original. Podemos sobrescrever valores na linha de comando (ou em um novo arquivo values).

```bash
helm upgrade retro-synth ./retro-synth-chart \
  --namespace dev \
  --set replicaCount=3
```

Verifique a mágica:
```bash
kubectl get pods -n dev -w
# Você verá novos pods nascendo.
```

### Passo 5: O Botão de Pânico (Rollback)
Ops! A nova versão tem um bug crítico. Precisamos voltar atrás imediatamente.

1.  Verifique o histórico de revisões:
    ```bash
    helm history retro-synth -n dev
    ```

2.  Volte para a versão 1:
    ```bash
    helm rollback retro-synth 1 -n dev
    ```

3.  Confirme que voltou ao estado original:
    ```bash
    kubectl get pods -n dev
```

---

## 4. ✅ Checklist de Entrega

- [ ] Instalar o chart com sucesso.
- [ ] Fazer um upgrade mudando uma configuração (`replicaCount` ou `image.tag`).
- [ ] Executar um rollback com sucesso.

---

## 5. 🧠 Desafio Extra

Tente instalar o mesmo chart em um namespace diferente (ex: `prod`) usando um arquivo de valores customizado que muda a porta do Service para `8080`.

```
