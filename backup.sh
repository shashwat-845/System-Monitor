#!/bin/bash

SOURCE=~/Documents
DEST=~/backup

DATE=$(date +%Y-%m-%d_%H-%M-%S)

tar -czf $DEST/backup_$DATE.tar.gz $SOURCE

echo "Backup completed successfully."
