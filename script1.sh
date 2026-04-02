#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software
# Software Audited: Git
# Description: Displays a welcome screen with system info
#              and confirms the open-source license of the OS.
# ============================================================

# --- Variables ---
STUDENT_NAME="[Your Name]"          # Replace with your name
SOFTWARE_CHOICE="Git"               # The OSS software we are auditing

# --- Collect system information using command substitution ---
KERNEL=$(uname -r)                  # Linux kernel version
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')  # Distro name
USER_NAME=$(whoami)                 # Currently logged-in user
HOME_DIR=$HOME                      # Home directory of current user
UPTIME=$(uptime -p)                 # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y %H:%M:%S')   # Formatted date and time
OS_LICENSE="GPL v2 (GNU General Public License version 2)"  # Linux kernel license

# --- Display the identity report ---
echo "================================================================"
echo "        OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT"
echo "================================================================"
echo ""
echo "  Student     : $STUDENT_NAME"
echo "  Software    : $SOFTWARE_CHOICE"
echo ""
echo "----------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "----------------------------------------------------------------"
echo "  Distribution: $DISTRO"
echo "  Kernel      : $KERNEL"
echo "  Logged in as: $USER_NAME"
echo "  Home Dir    : $HOME_DIR"
echo "  Uptime      : $UPTIME"
echo "  Date & Time : $CURRENT_DATE"
echo ""
echo "----------------------------------------------------------------"
echo "  LICENSE INFORMATION"
echo "----------------------------------------------------------------"
echo "  This Linux OS is covered under: $OS_LICENSE"
echo "  This means: you are free to use, study, modify, and"
echo "  redistribute this operating system — just like Git itself."
echo "================================================================"
