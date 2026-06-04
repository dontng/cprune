#!/bin/bash

INBOX="/home/djology/cprune/inbox"
MMDD=$(date +%m%d)
MONTH=$(date +"%B" | tr '[:upper:]' '[:lower:]')
DIR="$INBOX/$MONTH"

mkdir -p "$DIR"

# Find next available number (skip .done.md files)
n=1
while [ -f "$DIR/${MMDD}-$(printf '%02d' $n).md" ] || [ -f "$DIR/${MMDD}-$(printf '%02d' $n).done.md" ]; do
  n=$((n + 1))
done

FILE="$DIR/${MMDD}-$(printf '%02d' $n).md"
touch "$FILE"
echo "$FILE"
