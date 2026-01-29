# Lab 01: The Useless Box Deployment 📦

> **Nível:** Iniciante  
> **Tempo Estimado:** 30 minutos  
> **Foco:** Inventários, Variáveis por Ambiente e Ansible Vault.

---

## 1. 📖 Cenário Real

Você acabou de ser contratado como Engenheiro DevOps na **Useless Corp**, uma startup famosa por criar aplicações que não fazem absolutamente nada, mas com *alta disponibilidade*.

O time de desenvolvimento entregou a nova versão do sistema "Useless Box". Sua missão é criar uma automação que faça o deploy dessa aplicação em dois ambientes distintos: **Desenvolvimento (Dev)** e **Produção (Prod)**.

**Requisitos Críticos:**
1.  Os ambientes devem ser totalmente isolados (inventários separados).
2.  A senha de banco de dados de produção **JAMAIS** pode trafegar em texto plano.
3.  A configuração deve ser flexível para aceitar novos ambientes no futuro.

---

## 2. 🛠️ Estrutura do Lab

A infraestrutura já foi estruturada da seguinte forma:

```text
01-useless-box/
├── ansible.cfg             # Configurações do Ansible
├── site.yml                # O Playbook principal
├── inventory/              # Definição dos servidores (Onde?)
│   ├── dev/
│   └── prod/
├── group_vars/             # Variáveis comuns (O quê?)
│   ├── dev.yml
│   └── prod.yml
├── secrets/                # Segredos criptografados (Shh! 🤫)
│   ├── dev_secrets.yml
│   └── prod_secrets.yml
└── roles/                  # A lógica de instalação
    └── flask_app/
```

---

## 3. 🚀 Passo a Passo

### Passo 1: Reconhecimento
Entre na pasta do laboratório e verifique a conectividade com os hosts definidos no inventário de **Dev**.

```bash
cd ansible/labs/01-useless-box

# Testando conectividade (Ping)
ansible all -m ping -i inventory/dev/inventory.ini
```
*Se o ping falhar, verifique se você tem acesso SSH às máquinas ou use `localhost` para testes.*

### Passo 2: Gerenciando Segredos com Vault
Vamos criar os arquivos de segredos que serão usados pela aplicação. O Ansible Vault vai criptografar esses arquivos.

**Ambiente de DEV:**
```bash
# Senha sugerida para o vault: 'dev123'
ansible-vault create secrets/dev_secrets.yml
```
*Insira o conteúdo:*
```yaml
secret_api_token: "token-de-desenvolvimento-inseguro"
db_password: "admin"
```

**Ambiente de PROD:**
```bash
# Senha sugerida para o vault: 'prod123' (Na vida real, use senhas fortes!)
ansible-vault create secrets/prod_secrets.yml
```
*Insira o conteúdo:*
```yaml
secret_api_token: "TOKEN-PROD-SUPER-SECRETO-HASH-256"
db_password: "XyZ_Complex_Password_99!"
```

### Passo 3: Executando o Deploy
Agora vamos rodar o playbook `site.yml`. Note que precisamos passar a senha do vault (`--ask-vault-pass`).

**Deploy em DEV:**
```bash
ansible-playbook -i inventory/dev/inventory.ini site.yml --ask-vault-pass
```

**Deploy em PROD:**
```bash
ansible-playbook -i inventory/prod/inventory.ini site.yml --ask-vault-pass
```

---

## 4. ✅ Checklist de Entrega

Ao final deste lab, você deve ser capaz de:
- [ ] Explicar a diferença entre `inventory/dev` e `inventory/prod`.
- [ ] Demonstrar como visualizar um arquivo criptografado (`ansible-vault view`).
- [ ] Executar o playbook com sucesso em ambos os ambientes.
- [ ] Verificar que as variáveis `secret_api_token` foram aplicadas corretamente em cada ambiente (verifique os logs de saída do Ansible).

---

## 5. 🧠 Desafio Extra (Opcional)

A Useless Corp decidiu abrir um ambiente de **Staging** (Pré-produção).
1.  Crie a estrutura de pastas necessária para `staging`.
2.  Crie um `staging_secrets.yml` com uma senha de vault diferente.
3.  Execute o deploy no novo ambiente.

Boa sorte! 🤘