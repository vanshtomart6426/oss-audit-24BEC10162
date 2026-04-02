#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software
# Software Audited: Git
# Description: Checks if Git (or related packages) is installed,
#              shows version/license info, and prints a philosophy
#              note using a case statement.
# ============================================================

# --- The package we are inspecting ---
PACKAGE="git"   # Change to httpd, vlc, etc. to inspect others

echo "============================================"
echo "   FOSS Package Inspector"
echo "============================================"
echo ""

# --- Check if the package is installed using if-then-else ---
# We try 'git --version' first as it works on both RPM and Debian systems
if command -v $PACKAGE &>/dev/null; then
    echo "[OK] '$PACKAGE' is installed on this system."
    echo ""

    # Try to get package metadata — works on RPM-based systems (RHEL, Fedora, CentOS)
    if rpm -q $PACKAGE &>/dev/null; then
        echo "--- Package Details (RPM) ---"
        rpm -qi $PACKAGE | grep -E 'Version|License|Summary|URL'

    # Fallback for Debian/Ubuntu-based systems
    elif dpkg -l $PACKAGE &>/dev/null 2>&1; then
        echo "--- Package Details (dpkg) ---"
        dpkg -l $PACKAGE | grep -v "^|" | grep $PACKAGE

    else
        # If neither RPM nor dpkg, just show the version from the binary
        echo "--- Version Info ---"
        $PACKAGE --version
    fi

else
    echo "[NOT FOUND] '$PACKAGE' is NOT installed on this system."
    echo "To install Git:"
    echo "  On RHEL/Fedora : sudo dnf install git"
    echo "  On Ubuntu/Debian: sudo apt install git"
fi

echo ""
echo "============================================"
echo "   Open Source Philosophy Notes"
echo "============================================"
echo ""

# --- case statement: print a philosophy note based on package name ---
case $PACKAGE in
    git)
        echo "Git: Created by Linus Torvalds in 2005 after a dispute"
        echo "     over a proprietary VCS. It proved that decentralised,"
        echo "     community-driven tools can outperform commercial ones."
        ;;
    httpd | apache2)
        echo "Apache: The web server that built the open internet —"
        echo "        a foundation for millions of websites worldwide."
        ;;
    mysql | mariadb)
        echo "MySQL/MariaDB: Open source at the heart of millions of apps."
        echo "               MariaDB was forked when Oracle acquired MySQL."
        ;;
    vlc)
        echo "VLC: Built by students in Paris who simply needed a tool"
        echo "     that didn't exist. Freedom to build what you need."
        ;;
    firefox)
        echo "Firefox: A nonprofit's answer to browser monopoly —"
        echo "         open source as a defense of the open web."
        ;;
    python3 | python)
        echo "Python: Shaped entirely by a community for decades."
        echo "        Its PSF license lets knowledge flow freely."
        ;;
    *)
        # Default case if the package name doesn't match any above
        echo "Package '$PACKAGE' is open source — meaning its source"
        echo "code is available for anyone to read, modify, and improve."
        ;;
esac

echo ""
echo "============================================"
