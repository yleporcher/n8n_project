#!/bin/bash

BACKUP_DIR="./backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="${BACKUP_DIR}/n8n_backup_${TIMESTAMP}.tar.gz"

echo "Creating backup..."

# Créer le dossier de backup s'il n'existe pas
mkdir -p "${BACKUP_DIR}"

# Créer l'archive
tar -czf "${BACKUP_FILE}" -C ./data .

if [ $? -eq 0 ]; then
    echo "Backup created successfully: ${BACKUP_FILE}"

    # Garder seulement les 10 derniers backups
    ls -t "${BACKUP_DIR}"/n8n_backup_*.tar.gz 2>/dev/null | tail -n +11 | xargs -r rm
    echo "Old backups cleaned up (keeping last 10)"
else
    echo "Backup failed!"
    exit 1
fi
