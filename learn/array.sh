#!/bin/bash
read -a arr
len=${#arr[*]}
# echo $len
max=${arr[0]}
min=${arr[0]}
for i in "${arr[@]}"; do
    if [ "$max" -lt "$i" ]; then
        max=$i
    fi
    if [ "$min" -gt "$i" ]; then
        min=$i
    fi
done
echo $max $min
sum=0
for ((i = 0; i < len; i++)); do
    sum=$((sum + arr[i]))
done
echo $sum
echo "scale=3; $sum / $len" | bc
revarr=()
for ((i = len - 1; i >= 0; i--)); do
    rev+=("&{arr[i]}")
done
echo "${arr[@]}"
echo "${revarr[@]}"
