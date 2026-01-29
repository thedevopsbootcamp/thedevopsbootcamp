# Módulo: Automação com Ansible

Bem-vindo ao módulo de Ansible! Aqui aprenderemos como automatizar o gerenciamento de configurações e o deploy de aplicações de forma simples, poderosa e sem agentes.

---

## 1. O que é Ansible?

O Ansible é uma ferramenta de **automação de TI** que gerencia configurações, provisiona infraestrutura e faz deploy de aplicações. Ele utiliza uma linguagem declarativa baseada em **YAML** (chamada de Playbooks) para descrever o estado desejado dos seus sistemas.

### 💡 Analogia: O Maestro da Infraestrutura
Imagine que você tem uma orquestra (seus servidores). Sem um maestro, cada músico (servidor) toca o que quer, quando quer. O **Ansible é o maestro**. Ele lê a partitura (Playbook) e garante que todos os músicos toquem a nota certa, no momento certo e em perfeita harmonia.

### Características Fundamentais
*   **Agentless (Sem Agentes):** Não requer instalação de software nos servidores alvo. A comunicação é feita via **SSH** (Linux) ou **WinRM** (Windows).
*   **Idempotente:** Você pode executar o mesmo playbook 1000 vezes; se o sistema já estiver no estado desejado, o Ansible não fará nada. Se algo estiver fora, ele corrige.
*   **Simples:** Usa YAML, que é legível por humanos.
*   **Modular:** Possui milhares de módulos prontos para interagir com Cloud, Redes, Bancos de Dados, etc.

---

## 2. Infraestrutura como Código (IaC)

O Ansible é uma ferramenta chave no mundo de IaC. Mas onde ele se encaixa comparado a outros players?

### Categorias de IaC

1.  **Provisionamento (Ex: Terraform, CloudFormation):**
    *   Foco em **criar** a infraestrutura (VPCs, Instâncias, Load Balancers).
    *   *Analogia:* Constroem a casa (paredes, encanamento, fiação).

2.  **Gerenciamento de Configuração (Ex: Ansible, Puppet, Chef):**
    *   Foco em **configurar** o que já existe (Instalar Nginx, ajustar timezones, criar usuários).
    *   *Analogia:* Decoram a casa (pintam paredes, instalam móveis, arrumam a cama).

### 🤝 O Casamento Perfeito: Terraform + Ansible
É comum usar o **Terraform** para subir as máquinas virtuais na nuvem e, em seguida, chamar o **Ansible** para instalar e configurar as aplicações dentro dessas máquinas.

---

## 3. Estrutura de um Projeto Ansible

Uma boa organização é vital para escalar sua automação. Abaixo, uma estrutura recomendada:

```text
ansible-project/
├── ansible.cfg             # Configurações globais (comportamento, usuário SSH, etc)
├── inventory/              # Onde estão listados seus servidores
│   ├── prod/hosts.ini
│   └── dev/hosts.ini
├── group_vars/             # Variáveis aplicadas a grupos de hosts
│   ├── all.yml             # Para todos os hosts
│   └── webservers.yml      # Apenas para o grupo webservers
├── roles/                  # Módulos reutilizáveis (O coração da organização!)
│   └── nginx/
│       ├── tasks/main.yml
│       ├── templates/
│       └── handlers/
└── site.yml                # O Playbook principal (Master Playbook)
```

### O conceito de Roles
Roles são como "pacotes" de automação. Em vez de escrever um playbook gigante, você quebra em pedaços lógicos.

*   **Tasks:** A lista de ações a serem executadas.
*   **Handlers:** Ações reativas (ex: reiniciar o Nginx apenas se o arquivo de config mudou).
*   **Templates:** Arquivos de configuração dinâmicos (usando Jinja2).
*   **Files:** Arquivos estáticos para cópia.

⚠️ **Atenção:** Sempre use Roles para manter seus playbooks limpos. O comando `ansible-galaxy init nome_da_role` cria essa estrutura para você.

---

## 4. Variáveis e Secrets (Ansible Vault)

Hardcodar senhas é uma falha grave de segurança. O **Ansible Vault** permite criptografar dados sensíveis.

### Comandos Essenciais do Vault

| Ação | Comando |
| :--- | :--- |
| **Criar** novo arquivo criptografado | `ansible-vault create secret.yml` |
| **Editar** arquivo existente | `ansible-vault edit secret.yml` |
| **Criptografar** arquivo em texto plano | `ansible-vault encrypt arquivo.yml` |
| **Descriptografar** | `ansible-vault decrypt arquivo.yml` |
| **Visualizar** sem descriptografar | `ansible-vault view secret.yml` |

Para rodar um playbook que usa vault:
```bash
ansible-playbook site.yml --ask-vault-pass
# Ou usando um arquivo de senha (ideal para CI/CD)
ansible-playbook site.yml --vault-password-file ~/.vault_pass.txt
```

---

## 5. Controle de Fluxo e Lógica

O Ansible permite lógica de programação dentro dos playbooks.

### Condicionais (`when`)
Executa uma tarefa apenas se a condição for verdadeira.

```yaml
- name: Instalar Apache apenas em RedHat
  yum:
    name: httpd
    state: present
  when: ansible_os_family == "RedHat"
```

### Loops (`loop`)
Repete uma tarefa para uma lista de itens.

```yaml
- name: Criar múltiplos usuários
  user:
    name: "{{ item }}"
    state: present
  loop:
    - alice
    - bob
    - charlie
```

### Templates com Jinja2 (`.j2`)
Permite criar arquivos de configuração dinâmicos.

*Exemplo de template Nginx:*
```nginx
server {
    listen {{ nginx_port }};
    server_name {{ inventory_hostname }};
}
```

---

## 6. Inventários Dinâmicos

Em nuvem, servidores nascem e morrem o tempo todo. Manter um arquivo de texto (`hosts.ini`) é inviável.
Inventários dinâmicos (Plugins) consultam a API da Cloud (AWS, Azure, GCP) para listar as máquinas em tempo real.

**Exemplo de plugin AWS (`aws_ec2.yml`):**
```yaml
plugin: amazon.aws.aws_ec2
regions:
  - us-east-1
filters:
  tag:Environment: production
```
Ao rodar, o Ansible pergunta para a AWS: *"Quem são as máquinas de produção agora?"* e executa o playbook nelas.

---

## 7. Qualidade e Testes

Automatizar bugs é perigoso. Teste seu código!

### Ansible Lint
Analisa seu código em busca de erros de sintaxe e más práticas.
```bash
pip install ansible-lint
ansible-lint site.yml
```

### Molecule
Framework para testar Roles. Ele:
1.  Cria um container Docker limpo.
2.  Roda sua Role nele.
3.  Verifica se funcionou (Idempotência e Testes).
4.  Destrói o container.

---

## 8. Laboratórios Práticos

A melhor forma de aprender é fazendo. Acesse a pasta `/labs` para os desafios:

1.  **[Lab 01: Useless Box - Estrutura e Secrets](./labs/01-useless-box/)**
    *   *Nível:* Iniciante
    *   *Foco:* Inventários, Variáveis, Vault e Roles.
2.  **[Lab 02: SDLC e Reporting](./labs/02-sldc/)**
    *   *Nível:* Intermediário
    *   *Foco:* Manipulação de arquivos, Jinja2 e relatórios HTML.
3.  **[Lab 03: Testes com Molecule](./labs/03-molecule/)**
    *   *Nível:* Avançado
    *   *Foco:* Testes automatizados de roles com Docker.
4.  **[Lab 04: Integração com Vagrant](./labs/04-vagrant/)**
    *   *Nível:* Iniciante
    *   *Foco:* Provisionamento local de VMs.

---

## Recapitulação

*   **Ansible** é automação *agentless* e *idempotente*.
*   **Playbooks** (YAML) descrevem *o que* deve ser feito.
*   **Inventory** lista *onde* deve ser feito.
*   **Roles** organizam e permitem reuso de código.
*   **Vault** protege seus segredos.
*   **Jinja2** traz dinamismo aos arquivos de configuração.

Agora, escolha um laboratório e mão na massa! 🚀