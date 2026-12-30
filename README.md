# 🛡️ InfraWatch v2.0 — Self-Healing Server Monitor & CI/CD Pipeline

Automated Linux server health monitor and Nginx recovery system built with **Bash**, **Docker Compose**, **Prometheus**, **Grafana**, and **GitHub Actions CI/CD**.

## 🚀 Core Capabilities
- **Resource Monitoring:** Tracks live CPU load, RAM, and disk utilization (`df -h`), triggering Discord Webhook alerts above `80%`.
- **Self-Healing Recovery:** Probes `http://localhost` every 15s and auto-restarts crashed `nginx` processes.
- **Observability Stack:** Visualizes real-time host metrics via **Prometheus** (`9090`), **Node Exporter**, and **Grafana** (`3000`).
- **Automated CI/CD:** GitHub Actions validates Bash syntax, builds the multi-container stack, and verifies live crash recovery on every push.

## ⚡ Quick Start
```bash
git clone https://github.com
cd InfraWatch-Self-Healing-Monitor
docker compose up -d --build
```

## 📸 Verification Proof

### 1. Live Nginx Crash & Auto-Recovery
![Self-Healing Demo](self-healing-demo.png)

### 2. Grafana Infrastructure Dashboard
![Grafana Dashboard](grafana-dashboard.png)
