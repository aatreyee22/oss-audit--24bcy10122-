#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Aatreyee
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")
echo "       Directory Audit Report"
echo "-------------------------------------"
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld $DIR | awk '{print $1}')
        OWNER=$(ls -ld $DIR | awk '{print $3}')
        GROUP=$(ls -ld $DIR | awk '{print $4}')
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
        echo "$DIR"
        echo " Permissions : $PERMS"
        echo " Owner       : $OWNER"
        echo " Group       : $GROUP"
        echo " Size        : $SIZE"
        echo "--------------------------------------"
    else
        echo "$DIR does not exist"
    fi
done
echo ""
echo "   Checking Git Configuration File"
echo "--------------------------------------"
GIT_CONFIG="$HOME/.gitconfig"
if [ -f "$GIT_CONFIG" ]; then
    PERMS=$(ls -l $GIT_CONFIG | awk '{print $1}')
    OWNER=$(ls -l $GIT_CONFIG | awk '{print $3}')
    GROUP=$(ls -l $GIT_CONFIG | awk '{print $4}')
    echo "Git Config File Found:"
    echo " Permissions : $PERMS"
    echo " Owner       : $OWNER"
    echo " Group       : $GROUP"
else
    echo "Git config file not found. I'll create one."
    git config --global user.name "Aatreyee"
    git config --global user.email "aatreyeesen2007@gmail.com"
    echo "File created. Details:"
    ls -l $GIT_CONFIG
fi
