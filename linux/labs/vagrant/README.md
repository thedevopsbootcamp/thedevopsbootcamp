# Lab 02: Ambientes Virtuais com Vagrant 📦

> **Nível:** Iniciante  
> **Tempo Estimado:** 20 minutos  
> **Foco:** IaC local, Virtualização e Provisionamento.

---

## 1. 📖 Cenário

"Funciona na minha máquina, mas não na sua".
Para acabar com isso, usamos o Vagrant. Ele cria máquinas virtuais idênticas para todo o time, baseadas em um arquivo de configuração.

---

## 2. ⚙️ Pré-requisitos

*   **VirtualBox** instalado.
*   **Vagrant** instalado.

---

## 3. 🚀 Passo a Passo

### Passo 1: O Vagrantfile
Abra o arquivo `Vagrantfile` nesta pasta.
Observe que ele define:
1.  O sistema operacional (`ubuntu/bionic64`).
2.  O IP da rede privada.
3.  Um script de provisionamento (`ubuntu_provision.sh`).

### Passo 2: Subindo a Máquina
No terminal, dentro desta pasta:

```bash
vagrant up
```
*Isso vai baixar a imagem (se não tiver), criar a VM no VirtualBox e rodar o script de instalação automaticamente.*

### Passo 3: Acessando a VM
Agora você é o administrador dessa máquina.

```bash
vagrant ssh
```
*Você estará dentro do Ubuntu. Tente rodar `cat /etc/os-release`.*

### Passo 4: Verificando o Provisionamento
O script `ubuntu_provision.sh` deveria ter instalado o Apache (ou Nginx).
Verifique se está rodando:

```bash
systemctl status apache2
# ou
curl localhost
```

### Passo 5: Ciclo de Vida
*   `vagrant suspend`: Pausa a VM (hiberna).
*   `vagrant resume`: Acorda.
*   `vagrant destroy`: Apaga tudo (use para limpar espaço).

---

## 4. ✅ Checklist de Entrega

- [ ] Subir a VM com `vagrant up`.
- [ ] Acessar via SSH.
- [ ] Confirmar que o software foi instalado automaticamente.
