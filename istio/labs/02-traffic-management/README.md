# Lab 02: Gerenciamento de Tráfego 🔀

> **Nível:** Intermediário  
> **Tempo Estimado:** 25 minutos  
> **Foco:** VirtualServices, DestinationRules e Canary Releases.

---

## 1. 📖 Cenário

A aplicação Bookinfo tem 3 versões do serviço de Reviews:
*   **v1:** Sem estrelas.
*   **v2:** Estrelas pretas.
*   **v3:** Estrelas vermelhas.

Atualmente, o Kubernetes faz load balancing aleatório (Round Robin). Você atualiza a página e cada hora vê uma versão. Isso é ruim.
Queremos controlar exatamente quem vê o quê.

---

## 2. ⚙️ Pré-requisitos

*   Lab 01 concluído (Bookinfo rodando).

---

## 3. 🚀 Passo a Passo

### Passo 1: Definindo os Subsets (Versões)
Antes de rotear, precisamos dizer ao Istio quais versões existem. O `DestinationRule` faz isso mapeando Labels do Kubernetes para "Subsets" do Istio.

```bash
cat <<EOF | kubectl apply -f -
apiVersion: networking.istio.io/v1alpha3
kind: DestinationRule
metadata:
  name: reviews
spec:
  host: reviews
  subsets:
  - name: v1
    labels:
      version: v1
  - name: v2
    labels:
      version: v2
  - name: v3
    labels:
      version: v3
EOF
```

### Passo 2: Travando na Versão 1
Vamos mandar 100% do tráfego para a v1 (sem estrelas).

```bash
cat <<EOF | kubectl apply -f -
apiVersion: networking.istio.io/v1alpha3
kind: VirtualService
metadata:
  name: reviews
spec:
  hosts:
  - reviews
  http:
  - route:
    - destination:
        host: reviews
        subset: v1
EOF
```
*Teste no navegador: Atualize várias vezes. Você só deve ver a versão SEM estrelas.*

### Passo 3: Roteamento por Usuário (Dark Launch)
Vamos configurar para que o usuário `jason` veja a **v2** (estrelas pretas), mas todo o resto continue na **v1**.

```bash
cat <<EOF | kubectl apply -f -
apiVersion: networking.istio.io/v1alpha3
kind: VirtualService
metadata:
  name: reviews
spec:
  hosts:
  - reviews
  http:
  - match:
    - headers:
        end-user:
          exact: jason
    route:
    - destination:
        host: reviews
        subset: v2
  - route:
    - destination:
        host: reviews
        subset: v1
EOF
```
*Teste:*
1.  Abra a página normalmente -> Sem estrelas (v1).
2.  Clique em "Sign in" (topo direito) e logue como `jason` (senha qualquer).
3.  Veja as estrelas pretas (v2)!

### Passo 4: Canary Deployment (Traffic Splitting)
Agora queremos liberar a **v3** (estrelas vermelhas) para 50% dos usuários.

```bash
cat <<EOF | kubectl apply -f -
apiVersion: networking.istio.io/v1alpha3
kind: VirtualService
metadata:
  name: reviews
spec:
  hosts:
  - reviews
  http:
  - route:
    - destination:
        host: reviews
        subset: v1
      weight: 50
    - destination:
        host: reviews
        subset: v3
      weight: 50
EOF
```
*Teste: Deslogue o usuário jason. Atualize a página várias vezes. Metade das vezes verá v1, metade v3.*

---

## 4. ✅ Checklist de Entrega

- [ ] Criar DestinationRules.
- [ ] Forçar tráfego para uma versão específica.
- [ ] Demonstrar roteamento baseado em Header (login do Jason).
- [ ] Dividir tráfego 50/50.
