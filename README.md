# 🛡️ InfraWatch — Self-Healing Linux Server Monitor

An automated Bash monitoring and self-healing tool built for Ubuntu Linux servers to track system resources (CPU, Memory, Disk) and automatically recover crashed web services (Nginx), complete with **Docker containerization** and a **GitHub Actions CI pipeline**.

## 🚀 Key Features
- **Resource Threshold Monitoring:** Tracks real-time RAM (`free -m`) and root disk usage (`df -h`) using `awk`.
- **Automated Self-Healing:** Detects when `nginx` is down via `systemctl is-active` and restarts it automatically without manual intervention.
- **Containerized Execution:** Packaged with a `Dockerfile` (`ubuntu:24.04`) for consistent, isolated execution across environments.
- **Automated CI Pipeline:** Configured with **GitHub Actions** (`.github/workflows/ci.yml`) to validate Bash syntax (`bash -n`) and verify Docker image builds on every push.

## 🛠️ Tech Stack
- **OS & Scripting:** Linux (Ubuntu), Bash (`awk`, `free`, `df`, `systemctl`)
- **Web Server:** Nginx
- **Containerization:** Docker
- **CI/CD & Version Control:** Git, GitHub, GitHub Actions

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
![InfraWatch Output](Screenshot%202026-12-16%20203529.png)
