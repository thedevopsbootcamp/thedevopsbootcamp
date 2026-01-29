# Lab 02: Cluster HA com Kubeadm e Vagrant 💀

> **Nível:** Avançado (Hard)  
> **Tempo Estimado:** 60-90 minutos  
> **Foco:** Alta Disponibilidade, Kubeadm, Etcd, HAProxy.

---

## 1. 📖 Cenário

Você está montando um Data Center On-Premises. Não tem AWS, não tem Azure.
Você precisa subir um cluster Kubernetes de Produção, tolerante a falhas. Se um servidor queimar, o cluster deve continuar rodando.

**Arquitetura:**
*   **2 Control Planes** (Para redundância do API Server/Etcd).
*   **2 Workers** (Para rodar as cargas).
*   **1 Load Balancer** (HAProxy para distribuir tráfego entre os Control Planes).

---

## 2. ⚙️ Pré-requisitos

*   Computador com 16GB+ de RAM.
*   **VirtualBox** instalado.
*   **Vagrant** instalado.

---

## 3. 🚀 Passo a Passo

### Passo 1: Infraestrutura (Vagrant)
Crie um arquivo `Vagrantfile` com o conteúdo abaixo e rode `vagrant up`.

```ruby
Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/bionic64"
  
  # Load Balancer
  config.vm.define "k8s-lb" do |lb|
    lb.vm.network "private_network", ip: "192.168.56.100"
    lb.vm.hostname = "k8s-lb"
    lb.vm.provider "virtualbox" do |v|
      v.memory = 1024
      v.cpus = 1
    end
  end

  # Masters
  (1..2).each do |i|
    config.vm.define "k8s-master-" + i.to_s do |node|
      node.vm.network "private_network", ip: "192.168.56.1" + (i - 1).to_s # 10, 11
      node.vm.hostname = "k8s-master-" + i.to_s
      node.vm.provider "virtualbox" do |v|
        v.memory = 2048
        v.cpus = 2
      end
    end
  end

  # Workers
  (1..2).each do |i|
    config.vm.define "k8s-worker-" + i.to_s do |node|
      node.vm.network "private_network", ip: "192.168.56.2" + (i - 1).to_s # 20, 21
      node.vm.hostname = "k8s-worker-" + i.to_s
      node.vm.provider "virtualbox" do |v|
        v.memory = 2048
        v.cpus = 2
      end
    end
  end
end
```

### Passo 2: Configurando o Load Balancer
Acesse a VM: `vagrant ssh k8s-lb`.

Instale e configure o HAProxy:
```bash
sudo apt update && sudo apt install haproxy -y
```

Edite `/etc/haproxy/haproxy.cfg` (adicione ao final):
```text
frontend k8s-api
    bind *:6443
    mode tcp
    option tcplog
    default_backend k8s-masters

backend k8s-masters
    mode tcp
    balance roundrobin
    option tcp-check
    server k8s-master-1 192.168.56.10:6443 check fall 3 rise 2
    server k8s-master-2 192.168.56.11:6443 check fall 3 rise 2
```
Reinicie: `sudo systemctl restart haproxy`.

### Passo 3: Preparação dos Nós (Masters e Workers)
**EM TODOS OS 4 NÓS (Masters e Workers):**

1.  **Desativar Swap:**
    ```bash
    sudo swapoff -a
    sudo sed -i '/ swap / s/^\(.*\)$/#\1/g' /etc/fstab
    ```

2.  **Módulos do Kernel:**
    ```bash
    cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
    overlay
    br_netfilter
    EOF
    sudo modprobe overlay
    sudo modprobe br_netfilter
    ```

3.  **Sysctl:**
    ```bash
    cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf
    net.bridge.bridge-nf-call-iptables  = 1
    net.bridge.bridge-nf-call-ip6tables = 1
    net.ipv4.ip_forward                 = 1
    EOF
    sudo sysctl --system
    ```

4.  **Instalar Containerd:**
    (Siga a doc oficial do Docker para instalar containerd.io).
    *Importante:* Configure o `SystemdCgroup = true` no `/etc/containerd/config.toml`.

5.  **Instalar Kubeadm, Kubelet, Kubectl:**
    (Siga a doc oficial do Kubernetes para adicionar o repositório apt e instalar os pacotes).

### Passo 4: Bootstrap do Primeiro Master
No `k8s-master-1`:

```bash
sudo kubeadm init \
  --control-plane-endpoint "192.168.56.100:6443" \
  --apiserver-advertise-address 192.168.56.10 \
  --pod-network-cidr 10.244.0.0/16 \
  --upload-certs
```
*Copie os comandos de `join` que aparecerem no final!*

### Passo 5: Join dos Outros Nós
1.  **No `k8s-master-2`:** Rode o comando de join específico para Control Planes (tem a flag `--control-plane`).
2.  **Nos Workers:** Rode o comando de join de workers.

### Passo 6: Rede (CNI)
No `k8s-master-1`:
```bash
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config

kubectl apply -f https://github.com/flannel-io/flannel/releases/latest/download/kube-flannel.yml
```

---

## 4. ✅ Checklist de Entrega

- [ ] `kubectl get nodes` mostra todos os 4 nós como `Ready`.
- [ ] Desligar o `k8s-master-1` e verificar se o cluster continua respondendo (HA).

---

## 5. 🧹 Cleanup

```bash
vagrant destroy -f
```
