# Módulo: Linux & Fundamentos 🐧

O Linux é a fundação de quase tudo em DevOps. Do container Docker à instância na AWS, tudo roda sobre o Kernel Linux.

---

## 1. O Sistema Operacional

### Kernel vs Shell
*   **Kernel:** O coração. Gerencia CPU, Memória e Dispositivos.
*   **Shell:** A interface. Onde você digita comandos (`bash`, `zsh`).

### Estrutura de Diretórios (FHS)
*   `/`: Raiz (Root).
*   `/etc`: Configurações.
*   `/var`: Arquivos variáveis (Logs, Spools).
*   `/bin` & `/usr/bin`: Executáveis (Comandos).
*   `/home`: Arquivos dos usuários.
*   `/proc` & `/sys`: Informações do Kernel (Virtual).

---

## 2. Permissões e Usuários

Linux é multiusuário. Segurança é baseada em **Dono (User)**, **Grupo (Group)** e **Outros (Others)**.

### Leitura (r), Escrita (w), Execução (x)
*   `chmod +x script.sh`: Dá permissão de execução.
*   `chmod 755`: Dono faz tudo, outros só leem/executam.
*   `chown user:group arquivo`: Muda o dono.

### Superusuário (Root)
*   **Root:** O deus do sistema. Pode tudo.
*   **Sudo:** "SuperUser Do". Permite mortais executarem comandos de root temporariamente.

---

## 3. Gerenciamento de Processos

Tudo é um processo.

*   `ps aux`: Lista processos rodando.
*   `top` / `htop`: Gerenciador de tarefas em tempo real.
*   `kill <PID>`: Envia sinal para fechar (SIGTERM).
*   `kill -9 <PID>`: Força bruta (SIGKILL).

### Systemd
O "pai" de todos os processos modernos. Gerencia serviços.
*   `systemctl start nginx`
*   `systemctl enable nginx` (Inicia no boot)
*   `systemctl status nginx`

---

## 4. Redes no Terminal

Esqueça a interface gráfica.
*   `ip addr`: Ver IPs.
*   `ss -tulpn`: Ver portas abertas (substituto do netstat).
*   `curl localhost:80`: Testar requisições HTTP.
*   `ping google.com`: Testar conectividade.

---

## 5. Automação com Bash Scripting

Por que fazer manualmente se você pode scriptar?
Scripts começam com **Shebang**: `#!/bin/bash`.

### Estruturas
*   **Variáveis:** `NOME="João"`
*   **Condicionais:** `if [ -f arquivo ]; then ... fi`
*   **Loops:** `for i in {1..10}; do ... done`

---

## 6. Laboratórios Práticos

1.  **[Lab 01: Automação com Shell Script](./labs/shell-script/)**
    *   Aprenda lógica de programação no terminal.
2.  **[Lab 02: Ambientes Virtuais com Vagrant](./labs/vagrant/)**
    *   Crie máquinas virtuais Linux no seu computador.
3.  **[Lab 03: NFS (Network File System)](./labs/nfs/)**
    *   Compartilhamento de arquivos em rede.
4.  **[Lab 04: Transferência Segura (SSH/SCP)](./labs/transferencia-de-arquivos-segura/)**
    *   Copiar arquivos entre servidores de forma segura.

---

## Recapitulação

*   **Linux** é mandatório para DevOps.
*   Entenda **Permissões** para não quebrar a segurança.
*   Use **Systemd** para gerenciar serviços.
*   Automatize tudo com **Bash**.