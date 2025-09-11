#!/bin/bash
if [[ -z "$1" ]]; then
    read -p "Enter the number of rows: " n
else
    n="$1"
fi
factorial() {
    num=$1
    fact=1
    for ((i = 1; i <= num; i++)); do
        fact=$((fact * i))
    done
    echo $fact
}
nCr() {
    n=$1
    r=$2
    fn=$(factorial $n)
    fr=$(factorial $r)
    fnr=$(factorial $((n - r)))
    echo $((fn / (fr * fnr)))
}
for ((i = 0; i < n; i++)); do
    for ((j = i; j < n; j++)); do
        echo -n "  "
    done
    for ((j = 0; j <= i; j++)); do
        val=$(nCr $i $j)
        echo -n "$val   "
    done
    echo
done
for ((i = n - 2; i >= 0; i--)); do
    for ((j = i; j < n; j++)); do
        echo -n "  "
    done
    for ((j = 0; j <= i; j++)); do
        val=$(nCr $i $j)
        echo -n "$val   "
    done
    echo
done
