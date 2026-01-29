# Lab 03: Múltiplos Ambientes com Workspaces 🔄

> **Nível:** Avançado  
> **Tempo Estimado:** 20 minutos  
> **Foco:** Workspaces, Condicionais e Gestão de Estado.

---

## 1. 📖 Cenário

O chefe mandou: "Em Dev, quero máquina barata. Em Prod, quero máquina parruda".
Você não vai duplicar o código. Vai usar **Workspaces**.

---

## 2. 🚀 Passo a Passo

### Passo 1: O Código Inteligente (`main.tf`)
Crie este arquivo. Note a lógica no `instance_type`.

```hcl
provider "aws" {
  region = "us-east-1"
}

locals {
  # Se for prod, usa t3.medium. Se não, t2.micro.
  instance_type = terraform.workspace == "prod" ? "t3.medium" : "t2.micro"
}

resource "aws_instance" "app" {
  ami           = "ami-0c7217cdde317cfec" # Ubuntu 22.04 (us-east-1)
  instance_type = local.instance_type
  
  tags = {
    Name        = "App-${terraform.workspace}"
    Environment = terraform.workspace
  }
}
```

### Passo 2: Criando o Ambiente DEV
```bash
terraform init
terraform workspace new dev
terraform apply -auto-approve
```
*Verifique na AWS: Você verá uma `t2.micro` chamada `App-dev`.*

### Passo 3: Criando o Ambiente PROD
```bash
terraform workspace new prod
terraform apply -auto-approve
```
*Verifique na AWS: Você verá uma `t3.medium` chamada `App-prod`.*

### Passo 4: Alternando
Para voltar para dev:
```bash
terraform workspace select dev
```

---

## 3. ✅ Checklist de Entrega

- [ ] Entender que o `terraform.tfstate` agora fica dentro da pasta `terraform.tfstate.d/`.
- [ ] Ter duas instâncias rodando simultaneamente com tamanhos diferentes.

---

## 4. 🧹 Cleanup

```bash
terraform workspace select dev
terraform destroy -auto-approve

terraform workspace select prod
terraform destroy -auto-approve
```
