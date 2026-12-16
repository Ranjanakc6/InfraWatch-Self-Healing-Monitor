# 🛡️ InfraWatch — Self-Healing Linux Server Monitor

An automated Bash monitoring and self-healing tool built for Ubuntu Linux servers to track system resources (CPU, Memory, Disk) and automatically recover crashed web services (Nginx).

## 🚀 Key Features
- **Resource Threshold Monitoring:** Tracks real-time RAM (`free -m`) and root disk usage (`df -h`) using `awk`.
- **Automated Self-Healing:** Detects when `nginx` is down via `systemctl is-active` and restarts it automatically without manual intervention.

## 🛠️ Tech Stack
- **OS:** Linux (Ubuntu)
- **Scripting:** Bash (`awk`, `free`, `df`, `systemctl`)
- **Web Server:** Nginx
- **Version Control:** Git & GitHub

## ⚙️ How to Run
```bash
git clone https://github.com
cd InfraWatch-Self-Healing-Monitor
chmod +x infrawatch.sh
./infrawatch.sh
```
## 📸 Terminal Output
![InfraWatch Output](Screenshot%202026-12-16%20203529.png)
