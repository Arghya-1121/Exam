#!/bin/bash
if [[ ! -z "$1" ]]; then
    filename="$1"
else
    read -p "Enter file name:     " filename
fi
if [[ ! -f "$filename" ]]; then
    echo "file does not exist"
    exit 1
fi
echo "No of lines into the file is:    $(wc -l <${filename})"
echo "No of words into the file is:    $(wc -w <${filename})"
echo "No of character into the file is:    $(wc -c <${filename})"
