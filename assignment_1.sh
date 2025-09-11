#!/bin/bash
if [[ -z "$1" ]]; then
    echo "source file is missing"
    exit 1
fi
if [[ -z "$2" ]]; then
    echo "desitnation file is missing"
    exit 1
fi
str="$(cat $1)"
echo "${str^^}" >$2
