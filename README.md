# 🛡️ InfraWatch — Self-Healing Linux Server Monitor

An automated Bash monitoring, alerting, and self-healing tool built for Ubuntu Linux servers to track system resources, verify live HTTP availability, rotate logs, and automatically recover crashed web services (Nginx), complete with **Docker containerization** and a **GitHub Actions CI pipeline**.

## 🚀 Key Features
- **Resource & Threshold Monitoring:** Tracks real-time CPU load, RAM utilization, and root disk usage (`df -h`), triggering alerts when disk usage crosses `80%`.
- **HTTP Health & Self-Healing Recovery:** Probes `http://localhost` via `curl` for an `HTTP 200` status and automatically restarts `nginx` if downtime is detected.
- **Instant Discord Alerts:** Sends real-time downtime, recovery, and disk warning alerts via Discord Webhook API.
- **Automated Log Rotation:** Compresses logs exceeding `1MB` into timestamped `.tar.gz` archives to prevent disk exhaustion.
- **Containerized & CI-Verified:** Packaged with a `Dockerfile` (`ubuntu:24.04`) and validated automatically via **GitHub Actions** (`bash -n` + `docker build`).

## 🛠️ Tech Stack
- **OS & Scripting:** Linux (Ubuntu), Bash (`awk`, `curl`, `tar`, `free`, `df`, `service`)
- **Web Server & Alerting:** Nginx, Discord Webhook API
- **Containerization & CI/CD:** Docker, Git, GitHub Actions

## ⚙️ How to Run

### Option 1: Direct Linux Execution
```bash
git clone https://github.com
cd InfraWatch-Self-Healing-Monitor
chmod +x infrawatch.sh
./infrawatch.sh
```

### Option 2: Run with Docker
```bash
docker build -t infrawatch-monitor .
docker run --rm infrawatch-monitor
```

## 📸 Terminal Output
## 📸 Terminal Output
![InfraWatch Output](Screenshot%202026-12-18%20190928.png)

