#!/bin/bash

# --- InfraWatch: Linux Server Health & Self-Healing Script ---
echo "=========================================="
echo "InfraWatch Health Report - $(date)"
echo "=========================================="

# 1. Memory (RAM) Usage Check
echo "Memory Usage: $(free -m | awk 'NR==2{printf "%.2f%%", $3*100/$2 }')"

# 2. Disk Space Check
echo "Disk Usage:   $(df -h / | awk 'NR==2 {print $5}')"

# 3. Nginx Self-Healing Check
if systemctl is-active --quiet nginx; then
    echo "[OK] Nginx service is RUNNING."
else
    echo "[ALERT] Nginx is DOWN! Attempting auto-restart..."
    sudo systemctl start nginx
    if systemctl is-active --quiet nginx; then
        echo "[RECOVERED] Nginx successfully restarted!"
    else
        echo "[CRITICAL] Failed to restart Nginx."
    fi
fi

