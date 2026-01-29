# Lab 02: Provisionando Infraestrutura (VPC + EC2) ☁️

> **Nível:** Intermediário  
> **Tempo Estimado:** 30 minutos  
> **Foco:** Networking, Compute e Organização de Arquivos.

---

## 1. 📖 Cenário

Sua empresa precisa de um servidor web isolado em uma rede própria.
Nada de usar a VPC default! Vamos construir tudo do zero.

---

## 2. 🚀 Passo a Passo

### Passo 1: Rede (`network.tf`)
Crie o arquivo `network.tf` para definir a infraestrutura de base.

```hcl
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "lab-vpc" }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "us-east-1a"
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }
}

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}
```

### Passo 2: Computação (`compute.tf`)
Agora o servidor. Usaremos um `data source` para achar a AMI do Ubuntu automaticamente.

```hcl
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }
}

resource "aws_instance" "web" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.public.id

  tags = { Name = "Web Server" }
}
```

### Passo 3: Provider (`main.tf`)
```hcl
provider "aws" {
  region = "us-east-1"
}
```

### Passo 4: Execução
```bash
terraform init
terraform apply
```

### Passo 5: Verificação
Vá no console da AWS:
1.  Veja a VPC criada (`10.0.0.0/16`).
2.  Veja a EC2 rodando.

---

## 3. 🧹 Cleanup

```bash
terraform destroy -auto-approve
```
