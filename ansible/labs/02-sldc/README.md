# Lab 02: Inventário Dinâmico & Relatórios Automatizados 📊

> **Nível:** Intermediário  
> **Tempo Estimado:** 45 minutos  
> **Foco:** AWS Dynamic Inventory, Jinja2 Reporting e Gerenciamento de Configuração.

---

## 1. 📖 Cenário Real

Você atua como **SRE (Site Reliability Engineer)** na **CloudOps Inc.**, uma empresa que usa Auto Scaling Groups na AWS. Isso significa que servidores nascem e morrem automaticamente dependendo do tráfego.

O problema: manter um arquivo `hosts.ini` atualizado manualmente é impossível.

**Sua Missão:**
1.  Configurar o Ansible para descobrir automaticamente as instâncias EC2 rodando na AWS.
2.  Garantir que o Nginx esteja instalado em todas elas.
3.  Gerar um relatório automatizado (HTML/Markdown) sobre a saúde desses servidores.

---

## 2. ⚙️ Pré-requisitos

*   Uma conta AWS com chaves de acesso (Access Key/Secret Key).
*   Permissões de leitura no EC2 (`AmazonEC2ReadOnlyAccess`).
*   Python `boto3` instalado (`pip install boto3 botocore`).

---

## 3. 🚀 Passo a Passo

### Passo 1: Configuração do Inventário Dinâmico
O arquivo `aws_ec2.yml` é o plugin que conecta na AWS.

1.  Exporte suas credenciais:
    ```bash
    export AWS_ACCESS_KEY_ID='sua-key'
    export AWS_SECRET_ACCESS_KEY='sua-secret'
    export AWS_REGION='us-east-1'
    ```

2.  Teste se o Ansible consegue "ver" suas máquinas:
    ```bash
    ansible-inventory -i aws_ec2.yml --graph
    ```
    *Você deve ver uma árvore com suas instâncias EC2 agrupadas por tags, região, etc.*

### Passo 2: Provisionamento (Instalação do Nginx)
Agora que sabemos quem são os servidores, vamos garantir que o servidor web esteja rodando.

```bash
ansible-playbook -i aws_ec2.yml install_nginx.yml
```
*Este playbook instala o Nginx e cria uma página inicial personalizada.*

### Passo 3: Auditoria e Relatório
O time de gestão quer saber: "Quantos servidores estão online agora?".
Vamos rodar o playbook que checa o status HTTP de cada servidor e gera um relatório.

```bash
ansible-playbook -i aws_ec2.yml check_websites.yml
```

### Passo 4: Analisando o Resultado
O playbook acima gera um arquivo chamado `website_status_report.md` (ou HTML). Verifique o conteúdo gerado:

```bash
cat website_status_report.md
```

---

## 4. ✅ Checklist de Entrega

- [ ] Configurar corretamente o `boto3` e credenciais AWS.
- [ ] Listar instâncias EC2 dinamicamente sem editar arquivos de texto.
- [ ] Demonstrar o uso de templates Jinja2 para gerar arquivos de texto (o relatório).

---

## 5. ⚠️ Troubleshooting Comum

**Erro: "Failed to import the required Python library (botocore and boto3)"**
*   Solução: O Ansible está usando um Python diferente do que você instalou as libs. Tente forçar o interpretador:
    ```bash
    ansible-playbook -i aws_ec2.yml install_nginx.yml -e 'ansible_python_interpreter=/usr/bin/python3'
    ```

**Erro: Lista de hosts vazia**
*   Solução: Verifique se suas instâncias na AWS estão na mesma região configurada no `aws_ec2.yml` e se estão no estado `running`.

---

## 6. 🧠 Desafio Extra

Modifique o arquivo `aws_ec2.yml` para agrupar os hosts não apenas por tags, mas também por **Availability Zone** (ex: `us-east-1a`, `us-east-1b`). Use esse novo grupo para instalar um pacote diferente apenas nos servidores da zona `us-east-1a`.
