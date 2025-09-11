#!/bin/bash
read str
len=${#str}
is_palindrome=true
for ((i = 0; i < len / 2; i++)); do
    if [[ "${str:$i:1}" != "${str:$((len - i - 1)):1}" ]]; then
        is_palindrome=false
        break
    fi
done
if [[ "$is_palindrome" == "true" ]]; then
    echo palindrome
else
    echo not palindrome
fi
revstr=$(echo $str | rev)
if [[ $str == $revstr ]]; then
    echo palindrome
else
    echo not palindrome
fi
