#!/bin/bash

set -euo pipefail

echo -e "Данный скрипт предназначен для анализа файла журнала доступа nginx.\n"

echo "Top 5 IP addresses with the most requests:"

echo -e "$(cat nginx-access.log.txt | awk '{print $1}' | sort | uniq -c | sort -rk 1 | awk '{print $2 " - " $1 " requests"}' | head -5)\n"  










echo "Top 5 response status codes:"

echo "$(grep -oP '\s+\K[0-9]{3}(?=\s)' nginx-access.log.txt | sort | uniq -c | sort -rn | awk '{print $2 " - " $1 " requests"}' | head -5)"
