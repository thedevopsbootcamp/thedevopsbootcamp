TERRAFORM
Duração: 1h30 | Nível: Iniciante a Intermediário
Infraestrutura Completa com VPC, EC2, Security Groups e Workspaces

📋 ESTRUTURA DA AULA
Introdução ao Terraform e IaC (10 min)
Fundamentos Teóricos - Blocos e Sintaxe (15 min)
Exercício 1: Recursos Básicos e Outputs (20 min)
Exercício 2: Infraestrutura EC2 Completa (25 min)
Exercício 3: Workspaces Dev e Prod (15 min)
Resumo e Boas Práticas (5 min)

1. INTRODUÇÃO
1.1 O que é Infrastructure as Code?
Infrastructure as Code (IaC) é a prática de gerenciar infraestrutura através de código, permitindo versionamento, reprodutibilidade e automação.

Benefícios do IaC:
Versionamento com Git
Reprodutibilidade garantida
Automação completa
Documentação viva
Redução de erros humanos

1.2 Por que Terraform?
Multi-cloud (AWS, Azure, GCP)
Declarativo - você declara o estado desejado
Idempotente - mesma entrada = mesmo resultado
Gerenciamento de estado integrado
Grande ecossistema de providers

1.3 Setup do Ambiente
# Instalar Terraform
brew install terraform
terraform version

# Configurar AWS CLI
aws configure
aws sts get-caller-identity

# Criar key pair para SSH
aws ec2 create-key-pair --key-name terraform-aula \
  --query 'KeyMaterial' --output text > terraform-aula.pem
chmod 400 terraform-aula.pem

2. FUNDAMENTOS TEÓRICOS
2.1 Blocos Fundamentais

Bloco terraform
terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}


Bloco resource
resource "aws_instance" "web" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  tags = { Name = "Web Server" }
}

Bloco data
data "aws_ami" "ubuntu" {
  most_recent = true
  owners = ["099720109477"]
}

2.2 Comandos Essenciais
terraform init        # Inicializa
terraform plan        # Planeja mudanças
terraform apply       # Aplica mudanças
terraform destroy     # Destroi recursos
terraform console     # Console interativo

3. EXERCÍCIO 1: PRIMEIROS PASSOS
3.1 Objetivo
Criar recursos básicos S3, usar random provider, data sources e explorar outputs.

3.2 Estrutura do Projeto
mkdir terraform-aula
cd terraform-aula
touch main.tf variables.tf outputs.tf

3.3 Código Completo
Arquivo: main.tf

terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
    random = { source = "hashicorp/random", version = "~> 3.5" }
  }
}

provider "aws" { region = var.aws_region }

locals {
  base_name = "${var.project_name}-${terraform.workspace}"
}

resource "random_string" "suffix" {
  length = 8
  special = false
  upper = false
}

resource "aws_s3_bucket" "logs" {
  bucket = "${local.base_name}-logs-${random_string.suffix.result}"
}

Executar:
terraform init
terraform plan
terraform apply
terraform output

4. EXERCÍCIO 2: INFRAESTRUTURA EC2
4.1 Arquitetura
Vamos criar uma infraestrutura completa:
VPC com CIDR 10.0.0.0/16
Subnet Pública (10.0.1.0/24) - Web e App
Subnet Privada (10.0.2.0/24) - Database
Internet Gateway
3 Security Groups (web, app, db)
3 Instâncias EC2 usando for_each

4.2 Código: network.tf
# VPC
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  enable_dns_hostnames = true
}

# Subnet Pública
resource "aws_subnet" "public" {
  vpc_id = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true
}

# Internet Gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
}

4.3 Código: compute.tf com FOR_EACH
# Data source - AMI
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners = ["amazon"]
  filter {
    name = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# EC2 Instances com for_each
resource "aws_instance" "servers" {
  for_each = var.ec2_instances
  
  ami = data.aws_ami.amazon_linux_2.id
  instance_type = each.value.instance_type
  subnet_id = aws_subnet.public.id
  
  tags = { Name = "${local.base_name}-${each.key}" }
}

4.4 Variável ec2_instances
variable "ec2_instances" {
  type = map(object({
    instance_type = string
    description = string
  }))
  default = {
    web = { instance_type = "t2.micro", description = "Web Server" }
    app = { instance_type = "t2.micro", description = "App Server" }
    db = { instance_type = "t2.micro", description = "Database" }
  }
}

5. EXERCÍCIO 3: WORKSPACES
5.1 O que são Workspaces?
Workspaces permitem manter múltiplos estados isolados com o mesmo código:
Workspace DEV: Instâncias t2.micro, VPC 10.0.0.0/16
Workspace PROD: Instâncias t3.small, VPC 10.1.0.0/16
Estados completamente separados

5.2 Comandos de Workspace
# Ver workspace atual
terraform workspace show

# Criar workspace dev
terraform workspace new dev
terraform apply

# Criar workspace prod
terraform workspace new prod
terraform apply

# Alternar entre workspaces
terraform workspace select dev
terraform workspace select prod

5.3 Configuração por Workspace
variable "workspace_config" {
  type = map(object({
    vpc_cidr = string
    instance_type = string
  }))
  default = {
    dev = {
      vpc_cidr = "10.0.0.0/16"
      instance_type = "t2.micro"
    }
    prod = {
      vpc_cidr = "10.1.0.0/16"
      instance_type = "t3.small"
    }
  }
}

# Usar no código
locals {
  config = var.workspace_config[terraform.workspace]
}

6. RESUMO E BOAS PRÁTICAS
6.1 Conceitos Cobertos
Blocos fundamentais (terraform, provider, resource, data)
Variables complexas (map + object)
Outputs e interpolação
Locals e variáveis computadas
For_each para múltiplos recursos
Data sources (AMI lookup)
VPC, Subnets, Internet Gateway
Security Groups com regras
EC2 Instances
Workspaces (dev/prod)
State management
Terraform console

6.2 Comandos Essenciais
Comando
Descrição
terraform init
Inicializa providers
terraform plan
Mostra mudanças
terraform apply
Aplica mudanças
terraform destroy
Remove recursos
terraform workspace new
Cria workspace
terraform console
Console interativo


6.3 Checklist de Boas Práticas
Segurança:
Nunca commitar terraform.tfstate
Usar remote state em produção
Restringir Security Groups
Encriptar volumes EBS

Organização:
Separar código por tipo (network.tf, compute.tf)
Usar tags consistentes
Documentar variáveis e outputs

Workflow:
Sempre revisar terraform plan
Usar workspaces para ambientes
Testar em dev antes de prod

6.4 Cleanup - IMPORTANTE!
⚠️ Destrua os recursos para evitar custos:
terraform workspace select dev
terraform destroy -auto-approve

terraform workspace select prod
terraform destroy -auto-approve

🎓 CERTIFICADO DE CONCLUSÃO
Parabéns! 🎉
Você completou a aula Terraform Fundamentals com AWS EC2

Agora você domina:

✅ Infrastructure as Code com Terraform
✅ VPC, Subnets e Networking AWS
✅ EC2 Instances e Security Groups
✅ For_each e recursos dinâmicos
✅ Workspaces para múltiplos ambientes
✅ State management


Continue praticando! 🚀


Data: 08/12/2024
Versão: 2.0 - EC2 Edition
