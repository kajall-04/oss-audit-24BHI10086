#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author    : Kajal Pareek
# Reg No    : 24BHI10086
# ============================================================

echo "========================================"
echo "   Open Source Manifesto Creator"
echo "========================================"

# Take input from user
read -p "Tool you use daily: " TOOL
read -p "Freedom means (one word): " FREEDOM
read -p "What would you build & share: " IDEA

# Create file
TODAY=$(date "+%d-%m-%Y")
FILE="oss_manifesto_$(whoami).txt"

# Write content
{
echo "----- Open Source Manifesto -----"
echo "Name : Kajal Pareek"
echo "Reg  : 24BHI10086"
echo "Date : $TODAY"
echo ""
echo "Open source matters to me because of tools like $TOOL."
echo "They make technology accessible and collaborative."
echo ""
echo "Freedom, to me, means $FREEDOM."
echo "This aligns with open source values of transparency and sharing."
echo ""
echo "If given a chance, I would create $IDEA and make it freely available."
echo "So others can learn, build, and innovate further."
echo ""
echo "Open source is not just code — it is a mindset."
echo "----------------------------------"
} > "$FILE"

echo ""
echo "Manifesto created: $FILE"
echo ""
cat "$FILE"