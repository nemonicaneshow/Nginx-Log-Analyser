#!/bin/bash

set -euo pipefail

echo -e "Данный скрипт предназначен для анализа файла журнала доступа nginx.\n"

echo "Top 5 IP addresses with the most requests:"

echo "$(cat nginx-access.log.txt | awk '{print $1}' | sort | uniq -c | sort -rk 1 | awk '{print $2 " - " $1 " requests"}' | head -5)"  

