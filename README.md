# 🛡️ InfraWatch v2.0 — Automated CI/CD & Self-Healing Server Monitor

An end-to-end DevOps monitoring, alerting, and self-healing system built on Ubuntu Linux. It tracks CPU, RAM, and disk usage, auto-recovers crashed Nginx processes, visualizes live metrics via **Prometheus & Grafana**, and verifies every commit through an automated **GitHub Actions CI/CD pipeline**.

## 🏗️ Architecture & Stack
- **OS & Scripting:** Ubuntu Linux, Bash (`awk`, `curl`, `tar`, `free`, `df`, `service`)
- **Web & Alerting:** Nginx, Discord Webhook API, Automated `.tar.gz` Log Rotation
- **Containers:** Docker, Docker Compose (Multi-container orchestration)
- **Observability:** Prometheus, Node Exporter, Grafana (Port `3000`)
- **CI/CD:** Git, GitHub Actions (Syntax checks, stack build & live crash recovery tests)

## 🚀 Quick Start (Multi-Container Stack)
```bash
git clone https://github.com/Ranjanakc6/InfraWatch-Self-Healing-Monitor.git
cd InfraWatch-Self-Healing-Monitor
docker compose up -d --build
```
- **Web App (Nginx):** `http://localhost:8080`
- **Prometheus:** `http://localhost:9090`
- **Grafana Dashboard:** `http://localhost:3000` (Default: `admin` / `admin`)

## 🧪 Self-Healing Verification
```bash
docker exec infrawatch-app pkill -9 nginx
docker logs -f infrawatch-app
```
InfraWatch detects `HTTP 000` downtime and restarts Nginx automatically within 15 seconds.

## 📸 Output
![InfraWatch Terminal Output](Screenshot%202026-12-18%20190928.png)
