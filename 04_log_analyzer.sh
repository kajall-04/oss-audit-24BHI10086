#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author    : Kajal Pareek
# Reg No    : 24BHI10086
# ============================================================

FILE=$1
WORD=${2:-error}
TOTAL=0

echo "========================================"
echo "        Log Analyzer Tool"
echo "========================================"

# Validate input
if [ -z "$FILE" ]; then
    echo "Please provide a log file."
    exit 1
fi

if [ ! -f "$FILE" ]; then
    echo "File not found: $FILE"
    exit 1
fi

# Wait if file is empty
ATTEMPT=0
until [ -s "$FILE" ] || [ $ATTEMPT -ge 3 ]; do
    echo "File empty... waiting"
    sleep 2
    ATTEMPT=$((ATTEMPT + 1))
done

if [ ! -s "$FILE" ]; then
    echo "Still empty. Exiting."
    exit 1
fi

# Count keyword occurrences
while read -r LINE; do
    echo "$LINE" | grep -iq "$WORD"
    if [ $? -eq 0 ]; then
        TOTAL=$((TOTAL + 1))
    fi
done < "$FILE"

echo "Keyword '$WORD' found $TOTAL times"

# Show last matches
if [ $TOTAL -gt 0 ]; then
    echo ""
    echo "Recent matches:"
    grep -i "$WORD" "$FILE" | tail -5
fi

echo "========================================"