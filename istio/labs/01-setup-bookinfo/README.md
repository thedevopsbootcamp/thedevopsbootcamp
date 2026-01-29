# Lab 01: Instalação do Istio e App Bookinfo 📚

> **Nível:** Iniciante  
> **Tempo Estimado:** 20 minutos  
> **Foco:** Setup da Malha e Injeção de Sidecars.

---

## 1. 📖 Cenário

Você precisa preparar o cluster para receber microserviços monitorados. O primeiro passo é instalar o Control Plane do Istio e fazer o deploy de uma aplicação de teste chamada **Bookinfo** (uma livraria online composta por 4 microserviços em linguagens diferentes).

---

## 2. 🚀 Passo a Passo

### Passo 1: Baixar e Instalar o Istio
1.  Baixe a versão mais recente:
    ```bash
    curl -L https://istio.io/downloadIstio | sh -
    cd istio-*
    export PATH=$PWD/bin:$PATH
    ```

2.  Instale no cluster com perfil "demo" (ideal para aprendizado):
    ```bash
    istioctl install --set profile=demo -y
    ```

### Passo 2: Habilitar a Injeção Automática
O Istio só monitora o que ele "vê". Para isso, precisamos dizer a ele para injetar o sidecar Envoy nos pods do namespace `default`.

```bash
kubectl label namespace default istio-injection=enabled --overwrite
```

### Passo 3: Deploy da Aplicação Bookinfo
Agora vamos subir a aplicação. Como o namespace está rotulado, o Istio vai injetar os proxies automaticamente.

```bash
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/bookinfo/platform/kube/bookinfo.yaml
```

Verifique os Pods:
```bash
kubectl get pods
```
*Observe a coluna READY. Deve estar **2/2**. Isso significa que tem 2 containers no pod: 1 é a aplicação, o outro é o Envoy Proxy.*

### Passo 4: Expondo com Gateway
A aplicação está rodando, mas inacessível de fora. Vamos criar um **Istio Gateway**.

```bash
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/bookinfo/networking/bookinfo-gateway.yaml
```

### Passo 5: Acessando
Descubra a URL de acesso (Port-Forward se estiver no Kind/Minikube):

```bash
kubectl port-forward svc/istio-ingressgateway -n istio-system 8080:80
```
Acesse: `http://localhost:8080/productpage`

---

## 3. ✅ Checklist de Entrega

- [ ] `istioctl install` executado com sucesso.
- [ ] Label `istio-injection` aplicado no namespace.
- [ ] Pods rodando com 2 containers (2/2).
- [ ] Acesso à página `/productpage` funcionando.
