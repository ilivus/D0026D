#!/bin/bash

SOURCE="$HOME/"
DESTINATION_USER="wesama-0"
DESTINATION_HOST="192.168.214.80"

DESTINATION_DIR="/linn/backup"
DATE=$(date +%Y-%m-%d)

ssh $DESTINATION_USER@$DESTINATION_HOST "mkdir -p $DESTINATION_DIR/backup $DESTINATION_DIR/old_$DATE"

rsync -a --delete --backup --backup-dir="$DESTINATION_DIR/old_$DATE" \
    "$SOURCE" $DESTINATION_USER@$DESTINATION_HOST:"$DESTINATION_DIR/backup/"

echo "Backup klar: $(date)"









