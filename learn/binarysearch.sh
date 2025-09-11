#!/bin/bash
read -a arr
read key
len=${#arr[@]}
low=0
high=$((len - 1))
while [[ $low -le $high ]]; do
    mid=$(((low + high) / 2))
    if [[ $key -eq ${arr[$mid]} ]]; then
        echo $mid
        exit 0
    elif [[ $key -lt ${arr[$mid]} ]]; then
        high=$((mid - 1))
    else
        low=$((mid + 1))
    fi
done
echo "Not found"
