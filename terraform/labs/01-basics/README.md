# Lab 01: Fundamentos do Terraform 🏗️

> **Nível:** Iniciante  
> **Tempo Estimado:** 15 minutos  
> **Foco:** Providers, Resources e Outputs.

---

## 1. 📖 Cenário

Você precisa criar um Bucket S3 na AWS para guardar logs. O nome do bucket precisa ser único mundialmente, então vamos usar um gerador de strings aleatórias.

---

## 2. ⚙️ Pré-requisitos

*   Terraform instalado.
*   AWS CLI configurado com credenciais.

---

## 3. 🚀 Passo a Passo

### Passo 1: O Código
Crie um arquivo `main.tf` na pasta do lab:

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Recurso 1: String Aleatória
resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

# Recurso 2: Bucket S3
resource "aws_s3_bucket" "logs" {
  bucket = "meu-bucket-logs-${random_string.suffix.result}"
}

# Output: Mostra o nome do bucket ao final
output "bucket_name" {
  value = aws_s3_bucket.logs.id
}
```

### Passo 2: Inicializando (Init)
O Terraform precisa baixar os plugins (AWS e Random).

```bash
terraform init
```

### Passo 3: Planejando (Plan)
Veja o que será criado antes de gastar dinheiro.

```bash
terraform plan
```
*Você verá um "+" verde indicando criação.*

### Passo 4: Aplicando (Apply)
Agora vamos criar de verdade.

```bash
terraform apply
# Digite 'yes' quando solicitado.
```

### Passo 5: Verificação
O Terraform vai cuspir o nome do bucket no final (ex: `meu-bucket-logs-a1b2c3d4`).
Verifique na AWS:

```bash
aws s3 ls | grep meu-bucket
```

---

## 4. 🧹 Cleanup

```bash
terraform destroy -auto-approve
```
