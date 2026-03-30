#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author    : Kajal Pareek
# Reg No    : 24BHI10086
# ============================================================

echo "========================================"
echo "   Disk & Permission Audit Tool"
echo "========================================"

DIRECTORIES="/etc /var/log /home /usr/bin /tmp /usr/lib/libreoffice"

for D in $DIRECTORIES; do
    echo ""

    if [ -d "$D" ]; then
        INFO=$(ls -ld "$D")
        PERMISSION=$(echo $INFO | awk '{print $1}')
        OWNER=$(echo $INFO | awk '{print $3}')
        GROUP=$(echo $INFO | awk '{print $4}')
        SIZE=$(du -sh "$D" 2>/dev/null | cut -f1)

        echo "Directory : $D"
        echo "Owner     : $OWNER"
        echo "Group     : $GROUP"
        echo "Perms     : $PERMISSION"
        echo "Size      : $SIZE"
    else
        echo "[!] $D not found"
    fi

    echo "----------------------------------------"
done

# LibreOffice config check
CONFIG_PATH="$HOME/.config/libreoffice"

echo ""
echo "Checking LibreOffice Config..."

if [ -d "$CONFIG_PATH" ]; then
    ls -ld "$CONFIG_PATH"
else
    echo "LibreOffice config directory not available."
fi

echo "========================================"