#!/bin/bash
# Author: Anupam Kumar
# Roll Number: 2601010304
# Purpose: Create a compressed folder backup

if [ -z "$1" ]; then
    echo "Error: Please provide a folder path."
    echo "Usage: ./backup.sh <folder_path>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist: $SOURCE"
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FOLDER_NAME=$(basename "$SOURCE")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$FOLDER_NAME"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
    echo "Backup successful!"
    echo "Filename: $BACKUP_FILE"
    echo "Size: $SIZE"
    echo "$(date): $BACKUP_FILE | Size: $SIZE" >> "$LOG_FILE"
else
    echo "Error: Backup failed."
    exit 1
fi
