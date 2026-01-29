# nfs

## Arquitetura e Conceitos Básicos

O NFS é um protocolo que permite compartilhar sistemas de arquivos entre computadores em uma rede. A arquitetura do NFS segue um modelo cliente-servidor, onde:

Servidor NFS: Armazena os dados e os torna acessíveis através de exportações.
Cliente NFS: Monta os diretórios exportados do servidor e os utiliza como se fossem locais.

## Protocolos e Versões

NFSv2: Simples e confiável, porém limitado em recursos (máximo de 2 GB por arquivo).
NFSv3: Suporte a arquivos maiores, melhor desempenho com operações assíncronas.
NFSv4: Mais seguro (integração com Kerberos), eficiente, e compatível com firewalls.

## Funcionalidades do NFS

Compartilhamento de Arquivos: Transparente entre sistemas Linux e Unix.
Configuração de Acesso: Controle granular via exports no servidor.
Desempenho: Suporte a cache local no cliente.
Segurança: Integração com autenticação e criptografia.

## Arquitetura e Comunicação

NFSv4:
Opera exclusivamente sobre TCP, enquanto versões anteriores suportavam tanto TCP quanto UDP.
Não depende do serviço Portmap/RPCbind para alocação de portas dinâmicas, o que simplifica a configuração de firewalls.

NFSv2/v3:
Necessitam de portas dinâmicas para comunicação e dependem do Portmap/RPCbind, complicando a segurança.

2. Segurança

NFSv4:
Integração nativa com Kerberos, oferecendo autenticação, integridade e criptografia.
Introduz controle de acesso baseado em ACLs (Access Control Lists) mais avançadas e compatíveis com POSIX.

NFSv2/v3:
Baseiam-se no controle de permissões Unix tradicionais (UID/GID) e não possuem suporte nativo a Kerberos.


## Funcionalidades

NFSv4:

Introduz suporte a delegação de arquivos, permitindo que clientes realizem operações em cache de forma mais eficiente, reduzindo a comunicação com o servidor.

Inclui o conceito de stateful operations, rastreando o estado da conexão e permitindo melhorias no desempenho e controle.

Suporte integrado para lockeamento de arquivos sem necessidade de serviços adicionais, como o NLM (Network Lock Manager).

NFSv2/v3:

Funcionam de forma stateless, ou seja, o servidor não mantém informações sobre o estado da conexão. Isso limita algumas funcionalidades avançadas.

Requerem serviços adicionais para funcionalidades como lockeamento (ex.: NLM).

## Desempenho

NFSv4:
Melhor desempenho em redes WAN devido ao uso de RPC compostos (agregação de várias operações em um único comando).
Melhor manuseio de latência em redes lentas.

NFSv2/v3:
Enviam cada operação separadamente, o que aumenta a latência em redes de maior atraso ou congestionadas.


4. Configuração do Servidor NFS

Passo 1: Instalar os pacotes necessários

```bash
sudo apt update && sudo apt install nfs-kernel-server -y   # Debian/Ubuntu
sudo yum install nfs-utils -y                             # RHEL/CentOS
```

Passo 2: Criar o diretório a ser compartilhado

```bash
sudo mkdir -p /nfs/shared
sudo chmod 777 /nfs/shared   # Permitir acesso para testes
```

Passo 3: Configurar o arquivo /etc/exports
Edite o arquivo e adicione a linha:

```bash
/nfs/shared 192.168.1.0/24(rw,sync,no_subtree_check)
```

rw: Permite leitura e escrita.
sync: Garante que as alterações sejam gravadas no disco imediatamente.
no_subtree_check: Evita verificações de caminho para melhorar o desempenho.

Passo 4: Reiniciar o serviço NFS

```bash
sudo systemctl restart nfs-server   # Para RHEL/CentOS
sudo systemctl restart nfs-kernel-server # Para Debian/Ubuntu
```

Passo 5: Verificar exportações

```bash
sudo exportfs -v
```

5. Configuração do Cliente NFS

Passo 1: Instalar os pacotes necessários

```bash
sudo apt update && sudo apt install nfs-common -y   # Debian/Ubuntu
sudo yum install nfs-utils -y                      # RHEL/CentOS
```

Passo 2: Criar o ponto de montagem

```bash
sudo mkdir -p /mnt/nfs_shared
```

Passo 3: Montar manualmente
```bash
sudo mount 192.168.1.100:/nfs/shared /mnt/nfs_shared
```

Substitua 192.168.1.100 pelo IP do servidor.

Passo 4: Montagem automática via /etc/fstab

Adicione a seguinte linha ao arquivo:

```bash
192.168.1.100:/nfs/shared /mnt/nfs_shared nfs defaults 0 0
```

## Parâmetros de Configuração e Considerações de Segurança

Opções Comuns no /etc/exports

ro: Somente leitura.
rw: Leitura e escrita.
root_squash: Mapear acessos root para um usuário sem privilégios.
no_root_squash: Permite acesso root (não recomendado).

Segurança

Firewall: Permitir portas NFS (2049, RPC 111).
Autenticação: Usar Kerberos para autenticação segura.
Restringir IPs: Limitar exportações a sub-redes específicas.