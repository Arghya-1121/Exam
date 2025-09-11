#!/bin/bash
if [[ -z $1 ]]; then
    read filename
else
    filename=$1
fi
if [[ -f filename ]]; then
    echo file doesnot exist
    exit 1
fi
read word
a=$(grep -i -c $word $filename)
echo $a
