# Lab 01: Automação com Shell Script 🐚

> **Nível:** Iniciante  
> **Tempo Estimado:** 30 minutos  
> **Foco:** Lógica de programação, Bash e Automação.

---

## 1. 📖 Cenário

Você está cansado de rodar `df -h`, `free -m` e `uptime` todo dia em 50 servidores.
Sua missão é criar um script que faça isso automaticamente e te avise se algo estiver errado.

---

## 2. ⚙️ Pré-requisitos

*   Um terminal Linux (ou WSL/Mac).
*   Permissão de execução (`chmod +x`).

---

## 3. 🚀 Passo a Passo

### Passo 1: O Básico
Nesta pasta, você encontrará scripts numerados (`01` a `06`).
Execute um por um para entender a sintaxe.

```bash
# Dê permissão para todos
chmod +x *.sh

# Execute
./01.variaveis.sh
./02.funcoes.sh
# ...
```
*Abra os arquivos com `cat` ou seu editor para ler o código!*

### Passo 2: O Desafio (Health Check)
Crie um arquivo chamado `health-check.sh`.
Ele deve:
1.  Imprimir o **Uptime** do servidor.
2.  Verificar se o uso de **Disco** (/) passou de 10% (para teste, em prod seria 80/90).
3.  Verificar se o processo `docker` (ou outro serviço) está rodando.

**Exemplo de Solução (Tente fazer sozinho antes!):**

```bash
#!/bin/bash

echo "=== RELATÓRIO DE SAÚDE ==="
uptime

# Uso de Disco
USO=$(df / | grep / | awk '{ print $5 }' | sed 's/%//g')
if [ "$USO" -gt 10 ]; then
    echo "[ALERTA] Disco acima de 10%! Uso atual: $USO%"
else
    echo "[OK] Disco estável: $USO%"
fi

# Serviço (exemplo: sshd)
if systemctl is-active --quiet ssh; then
    echo "[OK] SSH rodando"
else
    echo "[ERRO] SSH parado!"
fi
```

### Passo 3: Testando
Execute seu script.
```bash
chmod +x health-check.sh
./health-check.sh
```

---

## 4. ✅ Checklist de Entrega

- [ ] Executar os scripts de exemplo.
- [ ] Criar o script de Health Check.
- [ ] Usar condicionais (`if`) e comandos do sistema (`df`, `systemctl`).
