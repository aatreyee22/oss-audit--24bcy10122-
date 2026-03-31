#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Aatreyee
PACKAGE="git"
echo "Checking package: $PACKAGE"
echo "--------------------------------"
# Check if package is installed 
if dpkg -l | grep -qw $PACKAGE; then
    echo "$PACKAGE is installed."
    echo ""

    # Package details
    dpkg -s $PACKAGE | grep -E 'Version|Maintainer|Description'
else
    echo "$PACKAGE is NOT installed."
fi

echo ""
echo "--------------------------------"
echo "Open Source Insights:"
echo ""
# Case statement for philosophy of Git (chosen software), 3 others (Apache, MySQL, VLC)
case $PACKAGE in
    git)
        echo "Git enables distributed collaboration and reflects the power of open development."
        ;;
    apache2)
        echo "Apache represents the web server that builts the open internet."
        ;;
    mysql-server)
        echo "MySQL deals with data storage for millions of applications."
        ;;
    vlc)
        echo "VLC proves that open tools can prove to be better than other proprietary media players."
        ;;
    
esac
