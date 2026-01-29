# Lab 03: Testes Automatizados com Molecule 🧪

> **Nível:** Avançado  
> **Tempo Estimado:** 40 minutos  
> **Foco:** Qualidade de código, TDD e Docker.

---

## 1. 📖 Cenário Real

Sua equipe cometeu um erro grave: um playbook foi aplicado em produção e quebrou a configuração do Nginx em 50 servidores, causando indisponibilidade.

Para evitar que isso se repita, a **Useless Corp** instituiu uma nova política: **Nenhuma role entra em produção sem testes automatizados.**

Sua missão é configurar e rodar o **Molecule**, uma ferramenta que cria um ambiente temporário (usando Docker), aplica sua role, verifica se tudo funcionou e depois destrói o ambiente.

---

## 2. ⚙️ Pré-requisitos

*   Docker instalado e rodando.
*   Python 3 e Pip.
*   Conhecimento básico de Roles.

---

## 3. 🚀 Passo a Passo

### Passo 1: Preparação do Ambiente
Entre no diretório e configure o ambiente virtual Python para isolar as dependências.

```bash
cd ansible/labs/03-molecule
python3 -m venv venv
source venv/bin/activate

# Instalação das ferramentas de teste
pip install molecule molecule-docker docker ansible-lint
ansible-galaxy collection install community.docker
```

### Passo 2: Explorando a Role
A role a ser testada está na pasta `molecule_test`. Vamos ver como o teste é definido.

```bash
cd molecule_test
cat molecule/default/molecule.yml
```
*Observe que o driver está configurado como `docker`. Isso significa que o Molecule vai criar um container para simular um servidor.*

### Passo 3: Ciclo de Vida do Teste
O Molecule possui várias etapas. Vamos rodar as principais manualmente para entender o processo.

1.  **Create:** Cria o container Docker.
    ```bash
    molecule create
    ```
    *Verifique com `docker ps`. Você verá um container rodando.*

2.  **Converge:** Aplica o playbook (sua role) no container.
    ```bash
    molecule converge
    ```
    *Aqui o Ansible roda de verdade dentro do container.*

3.  **Verify:** Roda testes de validação (se configurado).
    ```bash
    molecule verify
    ```

4.  **Destroy:** Remove o container.
    ```bash
    molecule destroy
    ```

### Passo 4: O Teste Completo
No dia a dia (e no CI/CD), rodamos tudo de uma vez:

```bash
molecule test
```
*Este comando executa todo o ciclo (lint -> destroy -> create -> converge -> idempotence -> verify -> destroy).*

---

## 4. ✅ Checklist de Entrega

- [ ] Entender o arquivo `molecule.yml`.
- [ ] Rodar o ciclo completo de testes (`molecule test`) com sucesso.
- [ ] Explicar por que a "Idempotência" é testada (o Molecule roda o playbook duas vezes para garantir que na segunda nada mude).

---

## 5. 🧠 Desafio Extra

Edite o arquivo `tasks/main.yml` da role e introduza um erro de sintaxe ou lógica. Rode `molecule test` e veja a falha acontecer. Corrija e faça o teste passar novamente.
