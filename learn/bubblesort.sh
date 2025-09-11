#!/bin/bash
read -p "Enter array:    " -a arr
len=${#arr[@]}
for ((i = 0; i < len - 1; i++)); do
    for ((j = i + 1; j < len; j++)); do
        if [[ ${arr[i]} -gt ${arr[j]} ]]; then
            temp=${arr[j]}
            arr[j]=${arr[i]}
            arr[i]=$temp
        fi
    done
done
echo "${arr[@]}"
