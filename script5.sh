#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software
# Software Audited: Git
# Description: Asks the user 3 interactive questions and generates
#              a personalised open source philosophy statement,
#              then saves it to a .txt file.
# ============================================================

# --- Alias concept demonstration ---
# In a real shell session, you could run:  alias today='date +%d\ %B\ %Y'
# Aliases create shorthand for longer commands — a form of transparency
# and customisation that open source promotes.
# Here we replicate it with a variable for script portability:
TODAY=$(date '+%d %B %Y')
AUTHOR=$(whoami)

echo "================================================================"
echo "   OPEN SOURCE MANIFESTO GENERATOR"
echo "================================================================"
echo ""
echo "  Answer three questions to generate your personal manifesto."
echo "  Your answers will be saved to a text file."
echo ""
echo "----------------------------------------------------------------"

# --- read: get interactive input from the user ---
read -p "  1. Name one open-source tool you use every day: " TOOL
read -p "  2. In one word, what does 'freedom' mean to you?  " FREEDOM
read -p "  3. Name one thing you would build and share freely: " BUILD

echo ""

# --- Validate: make sure none of the answers are empty ---
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "[ERROR] All three questions must be answered. Please re-run the script."
    exit 1
fi

# --- Output filename using string concatenation ---
OUTPUT="manifesto_${AUTHOR}.txt"

# --- Compose the manifesto paragraph and write it to the file ---
# Using >> appends; using > overwrites. We use > here for a fresh file each run.
{
echo "================================================================"
echo "   MY OPEN SOURCE MANIFESTO"
echo "   Generated on: $TODAY"
echo "   Author      : $AUTHOR"
echo "================================================================"
echo ""
echo "Every day, I rely on $TOOL — a tool built not for profit,"
echo "but because someone believed that knowledge and capability"
echo "should be freely shared. To me, freedom means $FREEDOM,"
echo "and that is exactly what open source software represents."
echo ""
echo "The open source movement is built on trust: the trust that"
echo "if you share your work, others will improve it, and the world"
echo "will be better for it. I believe in this so deeply that one day"
echo "I want to build $BUILD — and release it freely for anyone to use,"
echo "study, modify, and redistribute."
echo ""
echo "Like Git, which Linus Torvalds wrote and gave to the world,"
echo "the most powerful tools are often born not from corporations,"
echo "but from individuals who saw a problem and chose to solve it"
echo "in the open. That is the spirit I carry into my work."
echo ""
echo "-- $AUTHOR | $TODAY"
echo "================================================================"
} > "$OUTPUT"    # Write everything inside {} to the output file

# --- Confirm and display the saved manifesto ---
echo "----------------------------------------------------------------"
echo "  [SAVED] Your manifesto has been written to: $OUTPUT"
echo "----------------------------------------------------------------"
echo ""
cat "$OUTPUT"    # Display the contents of the saved file

echo ""
echo "================================================================"
