#!/bin/bash

BACKUP_DIR="./backups"
DATA_DIR="./data"

# Lister les backups disponibles
echo "Available backups:"
ls -la "${BACKUP_DIR}"/n8n_backup_*.tar.gz 2>/dev/null

if [ $# -eq 0 ]; then
    echo ""
    echo "Usage: pnpm run backup:restore <backup_file>"
    echo "Example: pnpm run backup:restore backups/n8n_backup_20241220_120000.tar.gz"
    exit 1
fi

BACKUP_FILE=$1

if [ ! -f "${BACKUP_FILE}" ]; then
    echo "Error: Backup file not found: ${BACKUP_FILE}"
    exit 1
fi

echo ""
echo "WARNING: This will replace all current n8n data!"
read -p "Are you sure you want to restore from ${BACKUP_FILE}? (y/N) " confirm

if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
    echo "Restore cancelled."
    exit 0
fi

echo "Stopping n8n..."
docker compose down

echo "Restoring backup..."
rm -rf "${DATA_DIR:?}"/*
tar -xzf "${BACKUP_FILE}" -C "${DATA_DIR}"

if [ $? -eq 0 ]; then
    echo "Restore completed successfully!"
    echo "Starting n8n..."
    docker compose up -d
else
    echo "Restore failed!"
    exit 1
fi
