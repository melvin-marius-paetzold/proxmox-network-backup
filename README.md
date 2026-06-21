# Proxmox VE Network Backup Automation 🚀

A professional, lightweight Bash script designed for Proxmox VE (PVE) environments to safeguard critical system configurations. It automates the backup of the network configuration directory (`/etc/network`), compresses it into a timestamped `.tar.gz` archive, and enforces a retention policy to automatically purge old backups and save storage space.

## Why this is critical
In Proxmox VE, the network configuration (`/etc/network/interfaces`) is the lifeline of the server. If this configuration is corrupted during manual networking tasks, bridge creation, or VLAN configurations, the server becomes unreachable. This script provides an automated disaster recovery fallback.

## Key Features
- 📦 **Automated Compression:** Bundles and compresses files using `tar` and `gzip` format.
- 🕒 **Precise Timestamping:** Appends a clear `YYYY-MM-DD_HH-MM-SS` format to avoid overwriting files.
- 🧹 **Retention Management:** Automatically cleans up backup files older than a user-defined period (default: 7 days) utilizing efficient `find` criteria.
- 🛡️ **Error Handling:** Features active exit status verification to report logs accurately.

## Installation & Usage

1. Connect to your Proxmox VE node via SSH.
2. Create a dedicated directory and download the script:
```bash
   mkdir -p /root/scripts
   cd /root/scripts
```
3. Make the script executable:
```bash
   chmod +x proxmox_backup.sh
```
4. Execute the script manually:
```bash
   ./proxmox_backup.sh
```
## Disaster Recovery (Restore Procedure)
If a network misconfiguration occurs, connect to the local physical console of your Proxmox machine and run the following command to restore the functioning state:
```bash
   tar -xzf /root/backups/YOUR_BACKUP_FILE_NAME.tar.gz -C /
```
## Automation via Cron
To fully automate this process, add the script to the system crontab
```text
0 0 * * * /root/scripts/proxmox_backup.sh > /dev/null 2>&1
```
