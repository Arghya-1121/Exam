#!/bin/bash
# FIRST_NAME="Hello World"
# echo "$FIRST_NAME"
# echo "What is your name?"
# read VAR1
# echo "$VAR1 hello!"
# read -p "Say some thing:   " n
# fact=1
# for ((i = 1; i <= n; i++)); do
#     echo "message"
#     fact=$((fact * i))
# done
# echo "$fact"
# read -p "Enter a string: " str
# rev=$(echo $str | rev)
#
# if [ "$str" == "$rev" ]; then
#     echo "$str is a palindrome"
# else
#     echo "$str is not a palindrome"
# fi
# read -p "Enter Number:     " n
# a=0
# b=1
# for ((i = 0; i < n; i++)); do
#     echo "$a"
#     temp=$a
#     a=$b
#     b=$((b + temp))
# done
# read -p "Enter a string: " str
# len=${#str}
# echo "The length fo the string is: $len"
# strUpper=${str^^}
# strlower=${str,,}
# echo "in uppercase: $strUpper"
# echo "in lowercase: $strlower"
# rev=$(echo $str | rev)
# echo "Reversed string: $rev"
# if [ "$str" == "$rev" ]; then
#     echo "$str is a palindrome"
# else
#     echo "$str is not a palindrome"
# fi
# echo "word count: $(echo $str | wc -w)"
# echo "character count: $(echo $str | wc -c)"
# anotherstring="Operating Systems"
# concat="$str $anotherstring"
# echo "Concatenated string: $concat"
# if [[ $anotherstring == *"Systems"* ]]; then
#     echo "$anotherstring contains 'Systems'"
# else
#     echo "$anotherstring does not contain 'Systems'"
# fi
# # justanotherstr="  Hello World  "
# # echo "Original string with spaces:'$justanotherstr'"
# # echo "After trimming leading and trailing spaces:'$(echo -e "${justanotherstr}" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')'"
# randomStr="some_thing.txt"
# echo "File extension of $randomStr is: ${randomStr##*.}"
# echo "File name without extension: ${randomStr%.*}"
# echo "removing suffix: ${randomStr%something*}"
