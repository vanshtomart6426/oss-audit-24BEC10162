#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software
# Software Audited: Git
# Description: Reads a log file line by line, counts occurrences
#              of a keyword, and shows the last 5 matching lines.
#              Accepts log file path and keyword as arguments.
# Usage:
#   ./script4_log_analyzer.sh /var/log/syslog error
#   ./script4_log_analyzer.sh /var/log/auth.log warning
# ============================================================

# --- Command-line arguments ---
LOGFILE=$1              # First argument: path to the log file
KEYWORD=${2:-"error"}   # Second argument: keyword to search (default: "error")

# --- Counter variable to track matches ---
COUNT=0

echo "================================================================"
echo "   LOG FILE ANALYZER"
echo "================================================================"
echo ""

# --- Validate that the log file was provided and exists ---
if [ -z "$LOGFILE" ]; then
    echo "[ERROR] No log file specified."
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

if [ ! -f "$LOGFILE" ]; then
    echo "[ERROR] File not found: $LOGFILE"
    echo ""
    echo "Common Linux log files to try:"
    echo "  /var/log/syslog      (Debian/Ubuntu)"
    echo "  /var/log/messages    (RHEL/Fedora/CentOS)"
    echo "  /var/log/auth.log    (authentication events)"
    echo "  /var/log/kern.log    (kernel messages)"
    exit 1
fi

# --- Check if the file is empty; if so, warn the user ---
if [ ! -s "$LOGFILE" ]; then
    echo "[WARNING] The log file '$LOGFILE' is empty."
    echo "Please provide a non-empty log file."
    exit 1
fi

echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo ""
echo "----------------------------------------------------------------"
echo "  Scanning file..."
echo "----------------------------------------------------------------"
echo ""

# --- while read loop: read the file one line at a time ---
while IFS= read -r LINE; do

    # --- if-then: check if this line contains the keyword (case-insensitive) ---
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))    # Increment counter for each matching line
    fi

done < "$LOGFILE"   # Redirect file content into the while loop

# --- Print summary ---
echo "  Total lines scanned : $(wc -l < "$LOGFILE")"
echo "  Keyword matches     : $COUNT occurrence(s) of '$KEYWORD'"
echo ""

# --- Show last 5 matching lines for quick review ---
if [ $COUNT -gt 0 ]; then
    echo "----------------------------------------------------------------"
    echo "  Last 5 lines containing '$KEYWORD':"
    echo "----------------------------------------------------------------"
    # grep -i = case insensitive, pipe to tail to get last 5
    grep -i "$KEYWORD" "$LOGFILE" | tail -5
    echo ""
else
    echo "  No lines matched '$KEYWORD' in this file."
fi

echo "================================================================"
echo "  TIP: Git itself logs nothing to /var/log — it is a local tool."
echo "  However, web servers (Apache/Nginx) that serve Git repos DO"
echo "  log to /var/log. Open source logging is fully transparent!"
echo "================================================================"
