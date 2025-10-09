#!/bin/bash

SRC="$HOME/"
DEST_USER="wesama-0"
DEST_HOST="192.168.214.80"

DEST_DIR="/linn/backup"
DATE=$(date +%Y-%m-%d)

ssh $DEST_USER@$DEST_HOST "mkdir -p $DEST_DIR/backup $DEST_DIR/old_$DATE"

rsync -a --delete --backup --backup-dir="$DEST_DIR/old_$DATE" \
    "$SRC" $DEST_USER@$DEST_HOST:"$DEST_DIR/backup/"

echo "Backup klar: $(date)"









