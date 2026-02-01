#!/bin/bash

SOURCE="/home/$(whoami)/my_backup_project/source_files"
DEST="/home/$(whoami)/my_backup_project/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

FILENAME="backup_$DATE.tar.gz"

echo "Starting backup of $SOURCE...."

tar -czf $DEST/$FILENAME $SOURCE

if [ $? -eq 0 ]; then
    echo " Backup successfully created at $DEST/$FILENAME"
else
    echo " Backup failed!"
fi

find $DEST -type f -mtime +7 -name "*.tar.gz" -delete
echo " Old backups cleanup finished."
