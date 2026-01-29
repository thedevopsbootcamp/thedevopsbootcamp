# Módulo: Istio Service Mesh ⛵

Bem-vindo ao módulo de Istio! Aqui entraremos no mundo avançado da comunicação entre microserviços.

---

## 1. O Desafio dos Microserviços

Quando você quebra um monólito em 100 microserviços, você ganha agilidade, mas cria um pesadelo de rede.
*   Como garantir que o Serviço A pode falar com o Serviço B?
*   Como criptografar tudo (mTLS)?
*   Como ver onde uma requisição falhou?
*   Como fazer retries automáticos sem sujar o código da aplicação?

**A Resposta:** Service Mesh.

---

## 2. Arquitetura do Istio

O Istio funciona injetando um **Sidecar Proxy** (Envoy) ao lado de cada container da sua aplicação.

### Data Plane vs Control Plane
*   **Data Plane (Envoy):** São os proxies que interceptam todo o tráfego de rede (entrada e saída). Eles aplicam as regras (ex: "bloqueie esse IP", "envie 10% para v2").
*   **Control Plane (Istiod):** É o cérebro. Ele gerencia os proxies, distribui certificados de segurança e traduz suas configurações YAML para a linguagem do Envoy.

---

## 3. Principais Recursos (CRDs)

Para controlar a malha, você usa arquivos YAML específicos.

### 1. Gateway 🚪
A porta de entrada da malha (substituto turbinado do Ingress).
```yaml
kind: Gateway
spec:
  selector:
    istio: ingressgateway
  servers:
  - port: { number: 80, name: http, protocol: HTTP }
    hosts: ["*"]
```

### 2. VirtualService 🔀 (O Roteador)
Define **para onde** o tráfego vai. É aqui que você faz Canary Deployments.
```yaml
kind: VirtualService
spec:
  hosts: ["reviews"]
  http:
  - route:
    - destination: { host: reviews, subset: v1 }
      weight: 90
    - destination: { host: reviews, subset: v2 }
      weight: 10
```

### 3. DestinationRule 🛑 (As Regras)
Define o que acontece **após** o roteamento. Configura Load Balancing, Circuit Breakers e Subsets (versões).
```yaml
kind: DestinationRule
spec:
  host: reviews
  subsets:
  - name: v1
    labels: { version: v1 }
```

---

## 4. Observabilidade e Kiali 🔭

Uma das maiores vantagens do Istio é a visibilidade.
*   **Kiali:** Um dashboard incrível que desenha o mapa da sua rede em tempo real.
*   **Jaeger:** Rastreamento distribuído (Tracing).
*   **Grafana:** Métricas de latência, erros e volume.

---

## 5. Laboratórios Práticos

O Istio é complexo, então dividimos em partes:

1.  **[Lab 01: Instalação e Bookinfo](./labs/01-setup-bookinfo/)**
    *   Instalar Istio.
    *   Deploy da aplicação de exemplo.
    *   Entender a injeção de sidecars.
2.  **[Lab 02: Gerenciamento de Tráfego](./labs/02-traffic-management/)**
    *   Roteamento por Headers (Dark Launch).
    *   Canary Deployment (Traffic Splitting).
3.  **[Lab 03: Resiliência](./labs/03-resiliency/)**
    *   Circuit Breakers.
    *   Retries e Timeouts.
4.  **[Lab 04: Observabilidade com Kiali](./labs/04-observability/)**
    *   Visualizar a malha.
    *   Identificar gargalos.

---

## Recapitulação

*   **Istio** resolve problemas de rede sem alterar código.
*   **Sidecars (Envoy)** interceptam o tráfego.
*   **VirtualServices** controlam o roteamento.
*   **Kiali** mostra o que está acontecendo.