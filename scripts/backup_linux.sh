#!/bin/bash

SOURCE="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist"
    exit 1
fi

mkdir -p "$DEST" || exit 1

tar -czf "$DEST/linux-$TIMESTAMP.tar.gz" \
    -C "$HOME/assignment" linux || exit 1

echo "Backup saved successfully"

