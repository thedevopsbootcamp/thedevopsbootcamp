# Módulo: Observabilidade Cloud Native 🔭

Monitoramento diz *quando* algo quebrou. Observabilidade diz *por que* quebrou.

---

## 1. Os Três Pilares

### 1. Métricas (Metrics) 📊
*   **O que são:** Dados numéricos medidos ao longo do tempo (Time Series).
*   **Exemplo:** CPU Usage = 80%, Requests/sec = 200.
*   **Ferramenta:** Prometheus.
*   **Custo:** Baixo.

### 2. Logs 📝
*   **O que são:** Registros textuais de eventos discretos.
*   **Exemplo:** `[Error] Connection refused to DB`.
*   **Ferramenta:** Fluentd, Loki, ELK Stack.
*   **Custo:** Alto (muito volume de dados).

### 3. Rastreamento (Tracing) 🕵️
*   **O que são:** O caminho de uma requisição através de microserviços.
*   **Exemplo:** Front -> API -> Auth -> DB (onde demorou?).
*   **Ferramenta:** Jaeger, Tempo.

---

## 2. Prometheus: O Padrão Ouro

O Prometheus é o sistema de monitoramento padrão do Kubernetes.

### Arquitetura (Pull Model)
Diferente de agentes antigos (Zabbix, Nagios), o Prometheus não espera os servidores enviarem dados. Ele **vai até lá e busca** (Scrape).
1.  Sua aplicação expõe um endpoint `/metrics`.
2.  O Prometheus bate lá a cada 15s e coleta os dados.

### Tipos de Métricas
*   **Counter:** Só sobe (Total de Vendas).
*   **Gauge:** Sobe e desce (Memória livre).
*   **Histogram:** Distribuição (95% das requests demoram menos de 0.1s).

---

## 3. Grafana: A "Cara" dos Dados

O Prometheus coleta, mas é ruim de ver. O Grafana conecta no Prometheus e gera gráficos bonitos.

---

## 4. Laboratórios Práticos

1.  **[Lab 01: Instalando a Stack (Helm)](./labs/01-prometheus-stack/)**
    *   Suba Prometheus, Grafana e Alertmanager em 5 minutos.
2.  **[Lab 02: Instrumentação (Python)](./labs/02-instrumentation/)**
    *   Não monitore apenas infraestrutura. Crie métricas de negócio (Vendas, Estoque).
3.  **[Lab 03: Alertas Inteligentes](./labs/03-alerting/)**
    *   Configure regras para ser avisado antes do cliente reclamar.

---

## Recapitulação

*   **Prometheus** coleta métricas.
*   **Grafana** visualiza.
*   **Alertmanager** avisa.
*   **ServiceMonitor** é a cola mágica no Kubernetes.