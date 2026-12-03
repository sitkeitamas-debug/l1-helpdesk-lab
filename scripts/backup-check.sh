#!/usr/bin/env bash
DIR="${1:-/tmp/test-backups}"
echo "Mentesellenorzes: $DIR"
if [ ! -d "$DIR" ]; then
    echo "Hiba: nincs ilyen konyvtar"
    exit 1
fi
ls -1t "$DIR" | head -n 5
