#!/bin/bash
read abc
bca=$(echo "$abc" | tr 'a-z' 'A-Z')
echo $bca
bca=$(echo $bca | tr 'A-Z' 'a-z')
echo $bca
echo "removing"
echo "$(echo $bca | tr -d '0-9')"
echo "$(echo $bca | tr -d ' ')"
