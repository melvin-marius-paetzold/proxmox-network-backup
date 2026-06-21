#!/bin/bash

# ==============================================================================
# SCRIPT:      proxmox_backup.sh
# DESCRIPTION: Backs up the critical network configurations of Proxmox.
# AUTHOR:      Melvin
# ==============================================================================

# CONFIGURATION
SOURCE_DIR="/etc/network"
BACKUP_DIR="/root/backups"
RETENTION_DAYS=7

# Create the backup directory if it does not exist yet
mkdir -p "$BACKUP_DIR"

# Generate precise timestamp and backup filename
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/proxmox_net_backup_$TIMESTAMP.tar.gz"

echo "=== Backup process started: $(date) ==="

# Compress the network configuration folder
if tar -czf "$BACKUP_FILE" "$SOURCE_DIR" 2>/dev/null; then
    echo "[SUCCESS] Backup successfully created: $BACKUP_FILE"
else
    echo "[ERROR] Backup process failed!"
    exit 1
fi

# Automatically clean up old backups based on retention rules
echo "Purging backups older than $RETENTION_DAYS days..."
find "$BACKUP_DIR" -type f -name "proxmox_net_backup_*.tar.gz" -mtime +$RETENTION_DAYS -delete

echo "=== Backup process finished successfully ==="
