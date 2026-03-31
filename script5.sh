#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Aatreyee

echo "Answer the following 3 questions to generate your manifesto:"
echo ""

read -p "1. Name one open-source tool you use daily: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would like to build and share freely? " BUILD

DATE=$(date '+%d %B %Y')
OUTPUT="manifesto_$(whoami).txt"

echo "" > $OUTPUT
echo " Open Source Manifesto " >> $OUTPUT
echo "Date: $DATE" >> $OUTPUT
echo "" >> $OUTPUT

echo "For daily use, an open-source tool that I prefer to use is $TOOL." >> $OUTPUT
echo "I believe that open source represents $FREEDOM." >> $OUTPUT
echo "In the future, I wish to create $BUILD and share it freely." >> $OUTPUT

echo ""
echo "Manifesto saved to $OUTPUT"
echo ""
cat $OUTPUT
