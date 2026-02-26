#!/bin/bash

# Color codes for a professional UI
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <IP> <Start Port> <End Port>"
    exit 1
fi

TARGET=$1
START=$2
END=$3

echo -e "\n${GREEN}Starting scan on $TARGET...${NC}"
echo "---------------------------------------"

for ((port=$START; port<=$END; port++))
do
    STATUS=$(python3 src/scanner.py "$TARGET" "$port")

    if [ "$STATUS" == "OPEN" ]; then
        echo -e "[+] Port $port: ${GREEN}OPEN${NC}"
    fi
done

echo "---------------------------------------"
echo "Scan Complete."