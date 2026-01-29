# Lab 03: Resiliência e Engenharia de Caos 💥

> **Nível:** Avançado  
> **Tempo Estimado:** 20 minutos  
> **Foco:** Fault Injection, Timeouts e Circuit Breakers.

---

## 1. 📖 Cenário

O serviço de `ratings` (que dá as estrelas) está instável. Às vezes ele demora 10 segundos para responder.
Isso está travando a página inteira de produtos.
**Solução:**
1.  Vamos simular essa lentidão (Injeção de Falha).
2.  Vamos configurar um **Timeout** no serviço que chama o ratings (`reviews`), para que ele desista rápido e não trave o frontend.

---

## 2. ⚙️ Pré-requisitos

*   Lab 01 e 02 concluídos.

---

## 3. 🚀 Passo a Passo

### Passo 1: Injetando Caos (Delay)
Vamos dizer para o Istio: "Toda vez que o usuário `jason` acessar o `ratings`, atrase a resposta em 7 segundos".

```bash
cat <<EOF | kubectl apply -f -
apiVersion: networking.istio.io/v1alpha3
kind: VirtualService
metadata:
  name: ratings
spec:
  hosts:
  - ratings
  http:
  - match:
    - headers:
        end-user:
          exact: jason
    fault:
      delay:
        percentage:
          value: 100.0
        fixedDelay: 7s
    route:
    - destination:
        host: ratings
        subset: v1
  - route:
    - destination:
        host: ratings
        subset: v1
EOF
```
*Teste: Logue como `jason` e acesse a página. Ela vai demorar 7 segundos para carregar.*

### Passo 2: Configurando Timeout
Agora vamos proteger o sistema. Se o `ratings` demorar mais de 2 segundos, o `reviews` deve desistir.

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
        subset: v2
    timeout: 2s
EOF
```

### Passo 3: Verificando a Proteção
1.  Logue como `jason` novamente.
2.  Atualize a página.
3.  **Resultado:** A página carrega em 2 segundos (não 7)! A seção de "Reviews" mostrará uma mensagem de erro (Sorry, product reviews are currently unavailable for this book), mas o resto da página (Detalhes, Título) carregou perfeitamente.

Isso é **Fail Fast**!

---

## 4. ✅ Checklist de Entrega

- [ ] Injetar um delay artificial com `VirtualService`.
- [ ] Configurar um `timeout` para abortar requisições lentas.
- [ ] Observar a falha parcial graciosa na interface.
