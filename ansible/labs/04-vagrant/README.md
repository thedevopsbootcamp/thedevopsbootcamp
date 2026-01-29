# Lab 04: Ambiente de Desenvolvimento Local com Vagrant 🏠

> **Nível:** Iniciante  
> **Tempo Estimado:** 30 minutos  
> **Foco:** Provisionamento local, VirtualBox e Integração Vagrant+Ansible.

---

## 1. 📖 Cenário Real

Você precisa desenvolver e testar um playbook complexo que altera configurações de rede e instala pacotes do sistema. Fazer isso diretamente na sua máquina de trabalho é perigoso (e pode "quebrar" seu OS). Fazer na nuvem gera custos.

**Solução:** Usar o **Vagrant** para subir uma máquina virtual (VM) descartável no seu computador e pedir para o Ansible configurá-la automaticamente. É assim que garantimos que "funciona na minha máquina" também funcionará em produção.

---

## 2. ⚙️ Pré-requisitos

*   **VirtualBox** instalado.
*   **Vagrant** instalado.
*   **Ansible** instalado na sua máquina host.

---

## 3. 🚀 Passo a Passo

### Passo 1: Entendendo o Vagrantfile
O arquivo `Vagrantfile` define como nossa VM será.

```bash
cd ansible/labs/04-vagrant
cat Vagrantfile
```

Procure pelo bloco de provisionamento:
```ruby
config.vm.provision "ansible" do |ansible|
  ansible.playbook = "playbook.yaml"
end
```
*Isso diz ao Vagrant: "Assim que a máquina ligar, rode este playbook nela".*

### Passo 2: Subindo a Máquina
Vamos criar e configurar a VM com um único comando:

```bash
vagrant up
```

**O que vai acontecer?**
1.  O Vagrant baixa a imagem do Ubuntu (se não tiver).
2.  Cria a VM no VirtualBox.
3.  Configura a rede SSH.
4.  **Chama o Ansible** para rodar o `playbook.yaml`.

### Passo 3: Verificando o Resultado
O playbook deveria ter instalado o Nginx (ou outro serviço definido). Vamos entrar na máquina e verificar.

```bash
vagrant ssh
```

Dentro da VM:
```bash
systemctl status nginx
# ou
curl localhost
```

### Passo 4: Ciclo de Desenvolvimento
Se você alterar o `playbook.yaml`, não precisa destruir a máquina e criar de novo. Basta rodar:

```bash
vagrant provision
```
Isso aplica apenas as mudanças do Ansible na VM já existente.

### Passo 5: Limpeza
Ao terminar, destrua o ambiente para liberar RAM e disco.

```bash
exit # (se estiver dentro da VM)
vagrant destroy -f
```

---

## 4. ✅ Checklist de Entrega

- [ ] Subir uma VM com `vagrant up`.
- [ ] Verificar que o Ansible rodou automaticamente durante o boot.
- [ ] Fazer uma alteração no playbook e aplicá-la com `vagrant provision`.

---

## 5. ⚠️ Dica Importante

Se você estiver no Windows, o Ansible não roda nativamente como controlador. Nesse caso, a recomendação é usar o WSL (Windows Subsystem for Linux) para rodar os comandos do Vagrant e Ansible.
