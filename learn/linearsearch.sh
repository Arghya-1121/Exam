#!/bin/bash
read -a arr
read key
for ((i = 0; i < ${#arr[@]}; i++)); do
    if ((key == arr[i])); then
        echo $i
        exit 0
    fi
done
echo "not found"
