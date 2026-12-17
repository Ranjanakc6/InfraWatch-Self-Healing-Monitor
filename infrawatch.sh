#!/bin/bash

# ==========================================================
# InfraWatch - Automated Self-Healing Linux Server Monitor
# ==========================================================

# 1. Configuration & Thresholds
LOG_DIR="$HOME/infrawatch/logs"
LOG_FILE="$LOG_DIR/infrawatch.log"
BACKUP_DIR="$LOG_DIR/backups"
SERVICE="nginx"
URL="http://localhost"
DISK_THRESHOLD=80
DISCORD_WEBHOOK_URL="YOUR_DISCORD_WEBHOOK_URL_HERE"

# Create log and backup directories if they don't exist
mkdir -p "$LOG_DIR" "$BACKUP_DIR"

# Function to send instant alerts via Discord Webhook API
send_discord_alert() {
    local MESSAGE=$1
    if [[ "$DISCORD_WEBHOOK_URL" != "YOUR_DISCORD_WEBHOOK_URL_HERE" ]]; then
        curl -s -H "Content-Type: application/json" \
             -d "{\"content\": \"🚨 **InfraWatch Alert:** $MESSAGE\"}" \
             "$DISCORD_WEBHOOK_URL" > /dev/null
    fi
}

echo "------------------------------------------------" | tee -a "$LOG_FILE"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Running InfraWatch Health Check..." | tee -a "$LOG_FILE"

# 2. CPU, RAM & Disk Utilization Check
CPU_LOAD=$(uptime | awk -F'load average:' '{print $2}' | xargs)
RAM_USED=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2 * 100}')
DISK_USED=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')

echo "[INFO] CPU Load: $CPU_LOAD | RAM: ${RAM_USED}% | Disk: ${DISK_USED}%" | tee -a "$LOG_FILE"

# Trigger alert if Disk usage exceeds threshold (80%)
if [ "$DISK_USED" -ge "$DISK_THRESHOLD" ]; then
    ALERT_MSG="Disk usage critical: ${DISK_USED}% used on $(hostname)!"
    echo "[WARNING] $ALERT_MSG" | tee -a "$LOG_FILE"
    send_discord_alert "$ALERT_MSG"
fi

# 3. HTTP Endpoint & Nginx Self-Healing Check
HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$HTTP_STATUS" -eq 200 ]; then
    echo "[OK] $SERVICE is UP and healthy (HTTP 200)." | tee -a "$LOG_FILE"
else
    DOWN_MSG="$SERVICE is DOWN (HTTP $HTTP_STATUS)! Attempting auto-restart..."
    echo "[ALERT] $DOWN_MSG" | tee -a "$LOG_FILE"
    send_discord_alert "$DOWN_MSG"

    # Attempt service recovery
    sudo service "$SERVICE" restart
    sleep 2

    # Verify recovery via HTTP status
    NEW_STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")
    if [ "$NEW_STATUS" -eq 200 ]; then
        REC_MSG="$SERVICE auto-restarted successfully! Website is back ONLINE."
        echo "[RECOVERED] $REC_MSG" | tee -a "$LOG_FILE"
        send_discord_alert "✅ $REC_MSG"
    else
        CRIT_MSG="$SERVICE auto-restart FAILED! Manual intervention required."
        echo "[CRITICAL] $CRIT_MSG" | tee -a "$LOG_FILE"
        send_discord_alert "❌ $CRIT_MSG"
    fi
fi

# 4. Automated Log Rotation & .tar.gz Backup (> 1MB)
if [ -f "$LOG_FILE" ] && [ "$(stat -c%s "$LOG_FILE")" -gt 1048576 ]; then
    TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
    tar -czf "$BACKUP_DIR/infrawatch_log_$TIMESTAMP.tar.gz" -C "$LOG_DIR" infrawatch.log
    > "$LOG_FILE"
    echo "[BACKUP] Old logs archived to infrawatch_log_$TIMESTAMP.tar.gz" | tee -a "$LOG_FILE"
fi

