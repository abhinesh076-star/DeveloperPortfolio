
#!/bin/bash

# DeveloperPortfolio Backup Automation

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup directory if it does not exist
mkdir -p "$BACKUP_DIR"

echo "================================"
echo "   PORTFOLIO BACKUP SYSTEM"
echo "================================"

# Create compressed backup
tar -czf "$BACKUP_DIR/DeveloperPortfolio_$TIMESTAMP.tar.gz" \
    --exclude="DeveloperPortfolio/.git" \
    -C "$(dirname "$PROJECT_DIR")" \
    "$(basename "$PROJECT_DIR")"

# Check whether backup was successful
if [ $? -eq 0 ]; then
    echo ""
    echo "Backup created successfully!"
    echo "Location: $BACKUP_DIR"
    echo "File: DeveloperPortfolio_$TIMESTAMP.tar.gz"
else
    echo ""
    echo "ERROR: Backup failed!"
    exit 1
fi

echo ""
echo "Backup process completed."
echo "================================"
