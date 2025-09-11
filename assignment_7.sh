#!/bin/bash
read -p "Enter the number of elements: " n
echo "Enter $n numbers in sorted order:"
for ((i = 0; i < n; i++)); do
    read arr[$i]
done
read -p "Enter the number to search: " key
low=0
high=$((n - 1))
found=0
while [ $low -le $high ]; do
    mid=$(((low + high) / 2))
    if [ ${arr[$mid]} -eq $key ]; then
        echo "Number $key found at position $((mid + 1))"
        found=1
        break
    elif [ ${arr[$mid]} -lt $key ]; then
        low=$((mid + 1))
    else
        high=$((mid - 1))
    fi
done
if [ $found -eq 0 ]; then
    echo "Number $key not found in the list."
fi
