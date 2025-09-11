#!/bin/bash
if [[ -z "$1" ]]; then
    read -p "enter the file name:     " filename
else
    filename="$1"
fi
if [[ ! -f "$filename" ]]; then
    echo "file doesn't exist"
    exit 1
fi
if [[ -z "$2" ]]; then
    read -p "enter the word:     " word
else
    word="$2"
fi
exist="$(grep -y -c ${word} ${filename})"
echo "$exist"
