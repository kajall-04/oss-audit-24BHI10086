#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author    : Kajal Pareek
# Reg No    : 24BHI10086
# University: VIT Bhopal University
# Course    : Open Source Software
# ============================================================

# --------- Package Name ----------
PKG="libreoffice"

echo "========================================"
echo "   FOSS Package Inspection Utility"
echo "========================================"
echo "Student : Kajal Pareek"
echo "Reg No  : 24BHI10086"
echo "----------------------------------------"
echo "Checking package: $PKG"
echo ""

# --------- Check Installation ----------
if command -v dpkg &>/dev/null; then
    dpkg -l | grep -w "$PKG" &>/dev/null
    INSTALLED=$?
else
    command -v soffice &>/dev/null
    INSTALLED=$?
fi

# --------- Output Result ----------
if [ $INSTALLED -eq 0 ]; then
    echo "[✔] $PKG is installed"

    # Get version info
    VERSION=$(dpkg -s "$PKG" 2>/dev/null | grep Version | awk '{print $2}')

    if [ -n "$VERSION" ]; then
        echo "Version : $VERSION"
    else
        echo "Version : $(soffice --version 2>/dev/null)"
    fi
else
    echo "[✘] $PKG is NOT installed"
    echo "Hint: Install using -> sudo apt install $PKG"
fi

echo ""
echo "----------- Package Insight -----------"

# --------- Case Statement ----------
case "$PKG" in
    libreoffice)
        echo "LibreOffice: A powerful open-source office suite."
        echo "It uses open standards and promotes software freedom."
        ;;
    apache2|httpd)
        echo "Apache: Backbone of many web servers worldwide."
        ;;
    mysql|mariadb)
        echo "MySQL/MariaDB: Reliable open-source database systems."
        ;;
    git)
        echo "Git: Distributed version control for developers."
        ;;
    firefox)
        echo "Firefox: Privacy-focused open web browser."
        ;;
    *)
        echo "$PKG: Part of the global open-source ecosystem."
        ;;
esac

echo "----------------------------------------"
echo "Inspection Complete"
echo "========================================"