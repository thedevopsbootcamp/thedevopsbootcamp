# Lab 02: Redes e Services 🌐

> **Nível:** Iniciante  
> **Tempo Estimado:** 20 minutos  
> **Foco:** Services (ClusterIP, NodePort) e Port-Forward.

---

## 1. 📖 Cenário

Seus pods estão rodando (Lab 01), mas ninguém consegue acessá-los. Pods têm IPs dinâmicos que mudam sempre.
Precisamos criar um **Service** para dar um endereço fixo e balancear a carga.

---

## 2. ⚙️ Pré-requisitos

*   Deployment `meu-site` rodando (do Lab 01).

---

## 3. 🚀 Passo a Passo

### Passo 1: O Service Interno (ClusterIP)
Vamos expor nosso deployment apenas para dentro do cluster.

```bash
kubectl expose deployment meu-site --port=80 --target-port=80 --name=meu-svc-interno --type=ClusterIP
```

Tente acessar do seu computador:
```bash
curl http://meu-svc-interno
# Erro! O nome não resolve e o IP é interno do cluster.
```

### Passo 2: O Canivete Suíço (Port-Forward)
Para acessar serviços internos (ClusterIP) do seu computador durante o desenvolvimento, usamos o port-forward.

```bash
kubectl port-forward svc/meu-svc-interno 8080:80
```
*Deixe o terminal aberto e acesse `http://localhost:8080` no navegador ou curl. Funciona!*
(Ctrl+C para parar).

### Passo 3: Exposição Externa (NodePort)
Agora queremos expor para fora sem precisar manter o terminal aberto.

```bash
kubectl expose deployment meu-site --port=80 --target-port=80 --name=meu-svc-externo --type=NodePort
```

Descubra a porta alocada (30000+):
```bash
kubectl get svc meu-svc-externo
```
*Olhe a coluna PORT(S). Ex: 80:31234/TCP. A porta externa é 31234.*

Acesse: `http://localhost:31234` (Se estiver usando Docker Desktop/Minikube).

---

## 4. ✅ Checklist de Entrega

- [ ] Entender que ClusterIP é isolado.
- [ ] Usar `port-forward` para debug.
- [ ] Criar um NodePort e acessar o serviço.
