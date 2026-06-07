#!/bin/bash

# Define the Nmap scripts directory
SCRIPT_DIR="/usr/share/nmap/scripts"

# Check for required arguments
if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Error: Missing arguments."
    echo "Usage: ./scan.sh <Target_IP_or_Domain> <Script_Name>"
    echo "Example: ./scan.sh 192.168.1.1 ftp-anon.nse"
    exit 1
fi

TARGET="$1"
INPUT_SCRIPT="$2"

# Append .nse extension if the user omitted it
if [[ ! "$INPUT_SCRIPT" =~ \.nse$ ]]; then
    FULL_SCRIPT_NAME="${INPUT_SCRIPT}.nse"
else
    FULL_SCRIPT_NAME="$INPUT_SCRIPT"
fi

# Define the full absolute path to the script file
FULL_SCRIPT_PATH="$SCRIPT_DIR/$FULL_SCRIPT_NAME"

# Verify that the script file actually exists in the directory
if [ ! -f "$FULL_SCRIPT_PATH" ]; then
    echo "Error: Script '$FULL_SCRIPT_NAME' not found in $SCRIPT_DIR"
    echo "Please check the filename and try again."
    exit 1
fi

echo "--------------------------------------------------"
echo "NMAP NSE SCRIPT SCANNER"
echo "--------------------------------------------------"
echo "Target IP/Domain : $TARGET"
echo "Picked Script    : $FULL_SCRIPT_PATH"
echo "Start Time       : $(date '+%Y-%m-%d %H:%M:%S')"
echo "--------------------------------------------------"

# Run Nmap with the exact script path from the directory
# -sV: Service version detection (helps the script match vulnerabilities)
# -Pn: Skip host discovery to force the scan
sudo nmap -sV -Pn --script="$FULL_SCRIPT_PATH" "$TARGET"

echo "--------------------------------------------------"
echo "Scan completed."
