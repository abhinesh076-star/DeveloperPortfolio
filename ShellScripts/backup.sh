#!/bin/bash
# Author: Abhinesh Kumar Singh
# Purpose: Create a compressed backup of a specified directory

# Check whether exactly one argument is provided
if [ "$#" -ne 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Check whether the specified directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: Directory does not exist: $SOURCE_DIR"
    exit 1
fi

# Create backup directory if it does not exist
mkdir -p "$BACKUP_DIR" || {
    echo "ERROR: Could not create backup directory."
    exit 1
}

# Create compressed timestamped archive
ARCHIVE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    FILE_SIZE=$(du -h "$ARCHIVE" | awk '{print $1}')

    echo "=========================================="
    echo "         BACKUP CREATED SUCCESSFULLY"
    echo "=========================================="
    echo "Backup file: $ARCHIVE"
    echo "File size: $FILE_SIZE"

    # Append backup details to log file
    echo "$(date) | $ARCHIVE | $FILE_SIZE" >> "$BACKUP_DIR/backup.log"

    echo "Backup log updated successfully."
    echo "=========================================="
else
    echo "ERROR: Backup failed."
    exit 1
fi
