# Módulo: Redes para DevOps 🌐

Você não precisa ser um engenheiro de telecomunicações, mas precisa saber como seus serviços se comunicam.

---

## 1. O Básico de TCP/IP

A internet roda sobre TCP/IP.
*   **IP (Internet Protocol):** O endereço (ex: `192.168.1.5`).
*   **TCP (Transmission Control Protocol):** Garante a entrega (confiável, mas mais lento). Usado em HTTP, SSH, DBs.
*   **UDP (User Datagram Protocol):** "Fire and forget" (rápido, mas pode perder pacotes). Usado em DNS, Streaming, Jogos.

---

## 2. Endereçamento e CIDR

Em Cloud (AWS/Azure), você define redes usando **CIDR** (Classless Inter-Domain Routing).

### O que significa `/24`?
Significa que os primeiros 24 bits são fixos (rede) e os últimos 8 variam (hosts).
*   `10.0.0.0/24` -> De `10.0.0.0` até `10.0.0.255` (256 IPs).
*   `10.0.0.0/16` -> De `10.0.0.0` até `10.0.255.255` (65.536 IPs).

### IPs Privados (RFC 1918)
Estes IPs não funcionam na internet pública.
*   `10.0.0.0` - `10.255.255.255` (Muito comum em VPCs).
*   `172.16.0.0` - `172.31.255.255` (Comum em Docker).
*   `192.168.0.0` - `192.168.255.255` (Redes domésticas).

---

## 3. DNS (Domain Name System)

O "catálogo telefônico" da internet.
*   **A Record:** Aponta Nome -> IP (ex: `google.com` -> `142.250...`).
*   **CNAME:** Aponta Nome -> Nome (ex: `www.google.com` -> `google.com`).
*   **TTL (Time To Live):** Quanto tempo o cache dura. Se você mudar o IP e o TTL for alto, vai demorar para propagar.

---

## 4. Portas Comuns

*   **22:** SSH (Acesso remoto).
*   **80/443:** HTTP/HTTPS (Web).
*   **53:** DNS.
*   **3306:** MySQL.
*   **5432:** Postgres.
*   **6379:** Redis.

---

## 5. Ferramentas de Debug

Quando "não conecta", use:

1.  **Ping:** O servidor está vivo?
    `ping 8.8.8.8`
2.  **Curl:** O serviço web responde?
    `curl -v http://localhost:8080`
3.  **Dig:** O DNS está resolvendo?
    `dig google.com`
4.  **Netcat (nc):** A porta está aberta?
    `nc -zv 192.168.1.5 22`

---

## 6. Laboratórios Práticos

1.  **[Lab 01: Roteamento com Docker](./labs/roteamento/)**
    *   Simule uma rede com múltiplos roteadores usando containers.
2.  **[Lab 02: VPN IPSec](./labs/ipsec/)**
    *   Conecte dois sites distantes via túnel criptografado.
3.  **[Lab 03: Tunelamento SSH](./labs/tunelamento-ssh/)**
    *   Acesse serviços protegidos usando Bastion Hosts (Jump Server).

---

## Recapitulação

*   Entenda **CIDR** para não faltar IP na sua VPC.
*   Entenda **DNS** para saber por que seu site saiu do ar.
*   Use **Curl** e **Netcat** antes de culpar o firewall.