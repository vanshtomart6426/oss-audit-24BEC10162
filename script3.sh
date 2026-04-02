#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software
# Software Audited: Git
# Description: Loops through key system directories and reports
#              their permissions, owner, and disk usage.
#              Also checks Git's own config directory.
# ============================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "================================================================"
echo "   DISK AND PERMISSION AUDITOR"
echo "================================================================"
echo ""
echo "  Format: [directory] => Permissions | Owner | Group | Size"
echo ""
echo "----------------------------------------------------------------"

# --- for loop: iterate over each directory in the array ---
for DIR in "${DIRS[@]}"; do

    # Check if the directory actually exists before reading it
    if [ -d "$DIR" ]; then
        # awk extracts fields: $1=permissions, $3=owner, $4=group from ls -ld output
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')
        # du -sh gives human-readable size; 2>/dev/null suppresses permission errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        echo "  $DIR"
        echo "    Permissions : $PERMS"
        echo "    Owner       : $OWNER  |  Group: $GROUP"
        echo "    Size        : $SIZE"
        echo ""
    else
        # Directory does not exist on this system — report it
        echo "  $DIR => DOES NOT EXIST on this system"
        echo ""
    fi
done

echo "----------------------------------------------------------------"
echo "   GIT-SPECIFIC DIRECTORY CHECK"
echo "----------------------------------------------------------------"
echo ""

# --- Check Git's global config file (present for any user who uses Git) ---
GIT_CONFIG="$HOME/.gitconfig"
GIT_SYSTEM_CONFIG="/etc/gitconfig"

# Check user-level Git config
if [ -f "$GIT_CONFIG" ]; then
    PERMS=$(ls -l "$GIT_CONFIG" | awk '{print $1}')
    OWNER=$(ls -l "$GIT_CONFIG" | awk '{print $3}')
    echo "  User Git config   : $GIT_CONFIG"
    echo "    Permissions : $PERMS  |  Owner: $OWNER"
    echo ""
else
    echo "  No user-level Git config found at $GIT_CONFIG"
    echo "  (Run 'git config --global user.name' to create one)"
    echo ""
fi

# Check system-level Git config
if [ -f "$GIT_SYSTEM_CONFIG" ]; then
    PERMS=$(ls -l "$GIT_SYSTEM_CONFIG" | awk '{print $1}')
    OWNER=$(ls -l "$GIT_SYSTEM_CONFIG" | awk '{print $3}')
    echo "  System Git config : $GIT_SYSTEM_CONFIG"
    echo "    Permissions : $PERMS  |  Owner: $OWNER"
else
    echo "  No system-level Git config found at $GIT_SYSTEM_CONFIG"
fi

echo ""
echo "================================================================"
echo "  WHY PERMISSIONS MATTER:"
echo "  Incorrect file permissions are a common security risk."
echo "  Open source tools like Git store credentials in config files —"
echo "  these should be readable only by the owning user (600 or 644)."
echo "================================================================"
