#!/bin/bash
echo -n "Enter a string: "
read str
rev_str=$(echo "$str" | rev)
echo "Reversed string: $rev_str"
if [ "$str" = "$rev_str" ]; then
    echo "The string is a palindrome."
else
    echo "The string is not a palindrome."
fi
