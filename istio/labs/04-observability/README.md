# Lab 04: Observabilidade com Kiali 🔭

> **Nível:** Intermediário  
> **Tempo Estimado:** 15 minutos  
> **Foco:** Visualização de topologia e Troubleshooting visual.

---

## 1. 📖 Cenário

Você configurou roteamentos complexos e timeouts. Mas como saber se está funcionando? Como explicar para o seu chefe o fluxo da aplicação?
O **Kiali** desenha um mapa em tempo real da sua arquitetura de microserviços.

---

## 2. ⚙️ Pré-requisitos

*   Istio instalado (Lab 01).
*   Pasta de instalação do Istio acessível.

---

## 3. 🚀 Passo a Passo

### Passo 1: Instalando os Addons
O Istio já vem com integrações prontas para Prometheus, Grafana, Jaeger e Kiali. Vamos instalá-las.

Entre na pasta onde você baixou o Istio (ex: `cd istio-1.24.0`) e rode:

```bash
kubectl apply -f samples/addons
```
*Isso vai criar os deployments no namespace `istio-system`.*

Verifique se subiu:
```bash
kubectl get pods -n istio-system
```

### Passo 2: Gerando Tráfego
O Kiali precisa de dados para desenhar o gráfico. Vamos gerar um loop de requisições na nossa aplicação Bookinfo.

Em um terminal separado:
```bash
# Se estiver usando port-forward na porta 8080
while true; do curl -s http://localhost:8080/productpage > /dev/null; sleep 1; done
```

### Passo 3: Acessando o Dashboard
O Istio CLI tem um atalho mágico para abrir o dashboard:

```bash
istioctl dashboard kiali
```
*Isso vai abrir seu navegador automaticamente.*

### Passo 4: Explorando a Malha
1.  No menu esquerdo, clique em **Graph**.
2.  No dropdown "Namespace", selecione **default**.
3.  Em "Display", marque **Traffic Animation** e **Security**.

**O que você deve ver:**
*   Um diagrama conectando `productpage` -> `reviews` -> `ratings`.
*   Setas animadas mostrando o fluxo.
*   Cadeados nos links (indicando que o mTLS está ativado automaticamente).
*   Se você ainda estiver com o Lab 03 ativo (Timeout/Fault), verá linhas vermelhas indicando erros!

---

## 4. ✅ Checklist de Entrega

- [ ] Instalar Kiali e Prometheus.
- [ ] Acessar o dashboard via `istioctl`.
- [ ] Visualizar o gráfico da aplicação Bookinfo.
- [ ] Identificar qual versão do `reviews` está recebendo tráfego.
