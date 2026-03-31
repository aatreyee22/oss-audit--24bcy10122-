#!/bin/bash
# Script 4: Log File Analyzer
# Author: Aatreyee
# Usage: ./script4.sh <logfile> [keyword]
# Example: ./script4.sh /var/log/dpkg.log error

LOGFILE=$1
KEYWORD=${2:-"error"}      # Default keyword is 'error'
COUNT=0

# Check if file exists
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found."
    exit 1
fi

# Check if file is empty
if [ ! -s "$LOGFILE" ]; then
    echo "File is empty."
    exit 1
fi

echo "Searching for keyword in $LOGFILE: $KEYWORD"
echo "--------------------------------------"

# Read file line by line
while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"
echo "Keyword '$KEYWORD' found $COUNT times in $LOGFILE."
echo "-------------------------------------------------"
echo ""
echo "Last 5 matching lines:"
grep -i "$KEYWORD" "$LOGFILE" | tail -5
