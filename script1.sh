#!/bin/bash
# Script 1: System Identity Report
# Author: Aatreyee | Course: Open Source Software

# --- Variables ---
STUDENT_NAME="Aatreyee"
SOFTWARE_CHOICE="Git"

# --- System Info ---
KERNEL=$(uname -r)
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
DATE=$(date)
DISTRO=$(lsb_release -d | cut -f2)

# --- Display Output ---
echo "======================================="
echo "   Open Source Audit — $STUDENT_NAME"
echo "======================================="
echo "Chosen Software : $SOFTWARE_CHOICE"
echo ""
echo "Kernel Version  : $KERNEL"
echo "Current User    : $USER_NAME"
echo "Home Directory  : $HOME_DIR"
echo "System Uptime   : $UPTIME"
echo "Current Date    : $DATE"
echo "Linux Distro    : $DISTRO"
echo ""
echo "License Info    : Linux is distributed under the GNU General Public License (GPL)"
echo "======================================="
