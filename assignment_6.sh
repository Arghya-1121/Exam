#!/bin/bash
read -p "Enter the number of elements: " n
echo "Enter $n numbers:"
for ((i = 0; i < n; i++)); do
    read arr[$i]
done
read -p "Enter the number to search: " key
found=0
for ((i = 0; i < n; i++)); do
    if [[ ${arr[$i]} -eq $key ]]; then
        echo "Number $key found at position $((i + 1))"
        found=1
        break
    fi
done
if [[ $found -eq 0 ]]; then
    echo "Number $key not found in the list."
fi
