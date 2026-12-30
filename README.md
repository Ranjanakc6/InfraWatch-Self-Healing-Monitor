# 🛡️ InfraWatch v2.0 — Self-Healing Server Monitor & CI/CD Pipeline

Automated Linux server health monitor and Nginx recovery system built with **Bash**, **Docker Compose**, **Prometheus**, **Grafana**, and **GitHub Actions CI/CD**.

## 🚀 Core Capabilities
- **Resource Monitoring:** Tracks live CPU load, RAM, and disk utilization (`df -h`), triggering Discord Webhook alerts above `80%`.
- **Self-Healing Recovery:** Probes `http://localhost` every 15s and auto-restarts crashed `nginx` processes.
- **Observability Stack:** Visualizes real-time host metrics via **Prometheus** (`9090`), **Node Exporter**, and **Grafana** (`3000`).
- **Automated CI/CD:** GitHub Actions validates Bash syntax, builds the multi-container stack, and verifies live crash recovery on every push.

## ⚡ Quick Start
```bash
git clone https://github.com/Ranjanakc6/InfraWatch-Self-Healing-Monitor.git
cd InfraWatch-Self-Healing-Monitor
docker compose up -d --build
```

## 📸 Verification Proof

### 1. Live Nginx Crash & Auto-Recovery
![Self-Healing Demo](self-healing-demo.png)

### 2. Grafana Infrastructure Dashboard
![Grafana Dashboard](grafana-dashboard.png)

## 🏗️ System Architecture

```mermaid
graph TD
    subgraph CI/CD Pipeline [GitHub Actions CI/CD]
        GH[GitHub Push / PR] --> LINT[Bash Syntax Check]
        LINT --> BUILD[Docker Compose Build]
        BUILD --> CHAOS[Chaos Test: pkill -9 nginx]
        CHAOS --> VERIFY[Verify HTTP 200 Auto-Recovery]
    end

    subgraph Docker Environment [Docker Compose Stack]
        subgraph App Container [infrawatch-app :8080]
            NGINX[Nginx Web Server :80]
            SCRIPT[infrawatch.sh Monitor Loop]
            SCRIPT -- "1. Health Check (curl)" --> NGINX
            SCRIPT -- "2. Auto-Restart on Failure" --> NGINX
        end

        NE[Node Exporter :9100]
        PROM[Prometheus :9090]
        GRAF[Grafana :3000]
        VOL[(grafana-storage Volume)]

        PROM -- "Scrapes Metrics (15s)" --> NE
        GRAF -- "Queries Data" --> PROM
        GRAF --- VOL
    end

    SCRIPT -- "3. Alert & Recovery Webhook" --> DISCORD[🚨 Discord Channel]
```
