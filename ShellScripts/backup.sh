
#!/bin/bash

# Author: Ritam Srivastava
# Roll Number: 2601010112
# Purpose: Create a compressed backup of a folder

# Check whether folder argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

# Check whether the source folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist: $SOURCE"
    exit 1
fi

# Create backup directory if it does not exist
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup filename
FILENAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE="$BACKUP_DIR/$FILENAME"

# Create compressed backup
if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then

    SIZE=$(du -h "$ARCHIVE" | awk '{print $1}')

    echo "======================================"
    echo "Backup created successfully!"
    echo "Backup filename: $FILENAME"
    echo "Backup size: $SIZE"
    echo "======================================"

    # Record successful backup in log file
    echo "$TIMESTAMP - SUCCESS - $FILENAME - Size: $SIZE" >> "$BACKUP_DIR/backup.log"

else
    echo "Error: Backup creation failed."

    # Record failed backup
    echo "$TIMESTAMP - FAILED - $SOURCE" >> "$BACKUP_DIR/backup.log"

    exit 1
fi
